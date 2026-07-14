import 'package:flutter/material.dart';

import '../../../core/services/course_service.dart';
import 'classes_screen.dart';

class CoursesScreen extends StatefulWidget {
  static const routeName = '/courses';

  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  List<Map<String, dynamic>> _courses = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadCourses();
  }

  Future<void> _loadCourses() async {
    try {
      final courses =
          await CourseService.instance.getCourses();

      if (!mounted) return;

      setState(() {
        _courses = courses;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to load courses: $e',
          ),
        ),
      );
    }
  }

  Future<void> _showAddCourseDialog() async {
    final titleController =
        TextEditingController();

    final descriptionController =
        TextEditingController();

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Create Course',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration:
                      const InputDecoration(
                    labelText: 'Course Name',
                    hintText:
                        'Mathematics Grade 10',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller:
                      descriptionController,
                  decoration:
                      const InputDecoration(
                    labelText: 'Description',
                  ),
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final title =
                    titleController.text.trim();

                if (title.isEmpty) return;

                try {
                  await CourseService.instance
                      .createCourse(
                    title: title,
                    description:
                        descriptionController.text
                            .trim(),
                  );

                  if (!mounted) return;

                  if (Navigator.of(context).canPop()) {
                    Navigator.pop(context);
                  }

                  await _loadCourses();

                  if (!mounted) return;

                  final currentContext = context;
                  if (!currentContext.mounted) return;

                  ScaffoldMessenger.of(currentContext)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Course created successfully',
                      ),
                    ),
                  );
                } catch (e) {
                  if (!mounted) return;

                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    SnackBar(
                      content: Text(
                        'Failed to create course: $e',
                      ),
                    ),
                  );
                }
              },
              child: const Text(
                'Create',
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteCourse(
    String courseId,
  ) async {
    try {
      await CourseService.instance
          .deleteCourse(courseId);

      await _loadCourses();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Course deleted',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to delete course: $e',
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
          'Courses (${_courses.length})',
        ),
      ),
      floatingActionButton:
          FloatingActionButton(
        onPressed: _showAddCourseDialog,
        child: const Icon(Icons.add),
      ),
      body: _loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : _courses.isEmpty
              ? const Center(
                  child: Text(
                    'No courses created yet.\nTap + to create one.',
                    textAlign: TextAlign.center,
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadCourses,
                  child: ListView.builder(
                    itemCount: _courses.length,
                    itemBuilder:
                        (context, index) {
                      final course =
                          _courses[index];

                      return Card(
                        margin:
                            const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.menu_book,
                          ),

                          title: Text(
                            course['title'] ?? '',
                          ),

                          subtitle: Text(
                            course['description'] ??
                                'No description',
                          ),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ClassesScreen(
                                  courseId:
                                      course['id'],
                                  courseTitle:
                                      course['title'],
                                  classCode:
                                      course['class_code'] ?? '',
                                ),
                              ),
                            );
                          },

                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              _deleteCourse(
                                course['id'],
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}