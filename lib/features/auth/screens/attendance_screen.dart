import 'package:flutter/material.dart';

import '../../../core/services/attendance_service.dart';

class AttendanceScreen extends StatefulWidget {
  static const routeName = '/attendance';

  final String classId;
  final String className;

  const AttendanceScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<AttendanceScreen> createState() =>
      _AttendanceScreenState();
}

class _AttendanceScreenState
    extends State<AttendanceScreen> {
  final _service = AttendanceService.instance;

  List<Map<String, dynamic>> students = [];

  final Map<String, bool> attendance = {};

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    try {
      final studentList =
          await _service.getStudentsForClass(
        widget.classId,
      );

      final existingAttendance =
          await _service.getTodayAttendance(
        widget.classId,
      );

      attendance.clear();

      for (final student in studentList) {
        final profile =
            student['profiles']
                as Map<String, dynamic>;

        final studentId =
            profile['id'].toString();

        attendance[studentId] =
            existingAttendance[studentId] ??
                true;
      }

      if (!mounted) return;

      setState(() {
        students = studentList;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to load attendance: $e',
          ),
        ),
      );
    }
  }

  Future<void> saveAttendance() async {
    try {
      for (final student in students) {
        final profile =
            student['profiles']
                as Map<String, dynamic>;

        final studentId =
            profile['id'].toString();

        await _service.saveAttendance(
          classId: widget.classId,
          studentId: studentId,
          present:
              attendance[studentId] ?? false,
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text('Attendance saved successfully'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to save attendance: $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final today =
        DateTime.now().toString().split(' ')[0];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
      ),
      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: saveAttendance,
        icon: const Icon(Icons.save),
        label: const Text('Save'),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : Column(
              children: [
                Card(
                  margin: const EdgeInsets.all(16),
                  child: Padding(
                    padding:
                        const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          widget.className,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Date: $today',
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Students: ${students.length}',
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: students.isEmpty
                      ? const Center(
                          child: Text(
                            'No students found in this class',
                          ),
                        )
                      : ListView.builder(
                          itemCount:
                              students.length,
                          itemBuilder:
                              (context, index) {
                            final item =
                                students[index];

                            final profile =
                                item['profiles']
                                    as Map<String,
                                        dynamic>;

                            final studentId =
                                profile['id']
                                    .toString();

                            final name =
                                profile[
                                        'full_name'] ??
                                    profile[
                                        'email'];

                            return Card(
                              margin:
                                  const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: CheckboxListTile(
                                title: Text(
                                  name.toString(),
                                ),
                                subtitle: Text(
                                  profile['email']
                                      .toString(),
                                ),
                                value:
                                    attendance[
                                            studentId] ??
                                        true,
                                onChanged: (value) {
                                  setState(() {
                                    attendance[
                                            studentId] =
                                        value ??
                                            false;
                                  });
                                },
                                secondary:
                                    Icon(
                                  (attendance[
                                              studentId] ??
                                          true)
                                      ? Icons.check_circle
                                      : Icons.cancel,
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}