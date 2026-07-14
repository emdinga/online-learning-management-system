import 'package:flutter/material.dart';

import '../../../core/services/student_dashboard_service.dart';
import 'student_class_details_screen.dart';

class StudentClassesScreen extends StatefulWidget {
  static const routeName = '/student-classes';

  const StudentClassesScreen({
    super.key,
  });

  @override
  State<StudentClassesScreen> createState() =>
      _StudentClassesScreenState();
}

class _StudentClassesScreenState
    extends State<StudentClassesScreen> {
  List<Map<String, dynamic>> classes = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadClasses();
  }

  Future<void> loadClasses() async {
    try {
      final result =
          await StudentDashboardService
              .instance
              .getMyClasses();

      if (!mounted) return;

      setState(() {
        classes = result;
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
            'Failed to load classes: $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Classes',
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : classes.isEmpty
              ? const Center(
                  child: Text(
                    'You are not enrolled in any classes yet.',
                  ),
                )
              : RefreshIndicator(
                  onRefresh: loadClasses,
                  child: ListView.builder(
                    itemCount: classes.length,
                    itemBuilder:
                        (context, index) {
                      final item =
                          classes[index];

                      final classData =
                          item['classes']
                              as Map<String,
                                  dynamic>?;

                      final courseData =
                          classData?['courses']
                              as Map<String,
                                  dynamic>?;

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
                              Icons.groups,
                            ),
                          ),
                          title: Text(
                            classData?[
                                    'class_name'] ??
                                'Unknown Class',
                          ),
                          subtitle: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            mainAxisSize:
                                MainAxisSize.min,
                            children: [
                              Text(
                                'Code: ${classData?['class_code'] ?? ''}',
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              Text(
                                courseData?[
                                        'title'] ??
                                    'No Course',
                              ),
                            ],
                          ),
                          trailing:
                              const Icon(
                            Icons
                                .arrow_forward_ios,
                            size: 16,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentClassDetailsScreen(
                                  classId:
                                      classData?[
                                              'id'] ??
                                          '',
                                  className:
                                      classData?[
                                              'class_name'] ??
                                          '',
                                  classCode:
                                      classData?[
                                              'class_code'] ??
                                          '',
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
