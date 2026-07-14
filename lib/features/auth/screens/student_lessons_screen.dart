import 'package:flutter/material.dart';

import '../../../core/services/lesson_service.dart';
import 'student_lesson_details_screen.dart';

class StudentLessonsScreen extends StatefulWidget {
  static const routeName = '/student-lessons';

  final String classId;
  final String className;

  const StudentLessonsScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<StudentLessonsScreen> createState() =>
      _StudentLessonsScreenState();
}

class _StudentLessonsScreenState
    extends State<StudentLessonsScreen> {
  final _service = LessonService.instance;

  List<Map<String, dynamic>> lessons = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadLessons();
  }

  Future<void> loadLessons() async {
    try {
      final result =
          await _service.getLessons(
        widget.classId,
      );

      if (!mounted) return;

      setState(() {
        lessons = result;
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
          content: Text(
            'Failed to load lessons: $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.className} Lessons',
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : lessons.isEmpty
              ? const Center(
                  child: Text(
                    'No lessons available yet.',
                  ),
                )
              : RefreshIndicator(
                  onRefresh: loadLessons,
                  child: ListView.builder(
                    itemCount:
                        lessons.length,
                    itemBuilder:
                        (context, index) {
                      final lesson =
                          lessons[index];

                      return Card(
                        margin:
                            const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading:
                              const Icon(
                            Icons.menu_book,
                          ),
                          title: Text(
                            lesson['title'] ??
                                '',
                          ),
                          subtitle: Text(
                            lesson['description'] ??
                                'No description',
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
                                    StudentLessonDetailsScreen(
                                  lessonId:
                                      lesson['id'],
                                  classId:
                                      widget.classId,
                                  className:
                                      widget.className,
                                  title:
                                      lesson['title'] ??
                                          '',
                                  description:
                                      lesson['description'] ??
                                          '',
                                  videoUrl:
                                      lesson['video_url'],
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