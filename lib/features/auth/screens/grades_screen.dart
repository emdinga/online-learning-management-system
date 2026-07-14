import 'package:flutter/material.dart';

import '../../../core/services/student_service.dart';

class GradesScreen extends StatefulWidget {
  final String classId;
  final String className;

  const GradesScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<GradesScreen> createState() =>
      _GradesScreenState();
}

class _GradesScreenState
    extends State<GradesScreen> {
  List<Map<String, dynamic>> students = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadStudents();
  }

  Future<void> loadStudents() async {
    try {
      final result =
          await StudentService.instance
              .getClassStudents(widget.classId);

      if (!mounted) return;

      setState(() {
        students = result;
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
            'Failed to load grades: $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.className} Grades',
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : students.isEmpty
              ? const Center(
                  child: Text(
                    'No students found',
                  ),
                )
              : ListView.builder(
                  itemCount: students.length,
                  itemBuilder:
                      (context, index) {
                    final student =
                        students[index];

                    final profile =
                        student['profiles'];

                    final fullName =
                        profile?['full_name'] ??
                            'Student';

                    final email =
                        profile?['email'] ?? '';

                    return Card(
                      margin:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading:
                            const CircleAvatar(
                          child: Icon(
                            Icons.person,
                          ),
                        ),
                        title: Text(
                          fullName,
                        ),
                        subtitle: Text(
                          email,
                        ),
                        trailing:
                            const Icon(
                          Icons
                              .arrow_forward_ios,
                        ),
                        onTap: () {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Detailed grades for $fullName coming next',
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}