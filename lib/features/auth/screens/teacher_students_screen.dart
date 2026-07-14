import 'package:flutter/material.dart';

import '../../../core/services/student_service.dart';

class TeacherStudentsScreen extends StatefulWidget {
  const TeacherStudentsScreen({super.key});

  @override
  State<TeacherStudentsScreen> createState() =>
      _TeacherStudentsScreenState();
}

class _TeacherStudentsScreenState
    extends State<TeacherStudentsScreen> {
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
              .getAvailableStudents();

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

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text('Error loading students: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Students',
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
                          student['full_name'] ??
                              'Student',
                        ),
                        subtitle: Text(
                          student['email'] ?? '',
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}