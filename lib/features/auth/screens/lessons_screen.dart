import 'package:flutter/material.dart';

import '../../../core/services/lesson_service.dart';
import 'lesson_details_screen.dart';

class LessonsScreen extends StatefulWidget {
  static const routeName = '/lessons';

  final String classId;
  final String className;

  const LessonsScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<LessonsScreen> createState() =>
      _LessonsScreenState();
}

class _LessonsScreenState
    extends State<LessonsScreen> {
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

  Future<void> createLesson() async {
    final titleController =
        TextEditingController();

    final descriptionController =
        TextEditingController();

    final videoController =
        TextEditingController();

    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            'Create Lesson',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,
              children: [
                TextField(
                  controller:
                      titleController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        'Lesson Title',
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextField(
                  controller:
                      descriptionController,
                  maxLines: 3,
                  decoration:
                      const InputDecoration(
                    labelText:
                        'Description',
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextField(
                  controller:
                      videoController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        'Video URL (optional)',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(
                context,
              ),
              child:
                  const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (titleController.text
                    .trim()
                    .isEmpty) {
                  return;
                }

                await _service
                    .createLesson(
                  classId:
                      widget.classId,
                  title:
                      titleController.text
                          .trim(),
                  description:
                      descriptionController
                          .text
                          .trim(),
                  videoUrl:
                      videoController.text
                          .trim(),
                );

                if (!mounted) return;

                Navigator.pop(
                  context,
                );

                loadLessons();
              },
              child:
                  const Text('Create'),
            ),
          ],
        );
      },
    );
  }

  Future<void> deleteLesson(
    String lessonId,
  ) async {
    try {
      await _service.deleteLesson(
        lessonId,
      );

      await loadLessons();

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text('Lesson deleted'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Failed to delete lesson: $e',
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
      floatingActionButton:
          FloatingActionButton(
        onPressed: createLesson,
        child:
            const Icon(Icons.add),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : lessons.isEmpty
              ? const Center(
                  child: Text(
                    'No lessons yet.\nTap + to create one.',
                    textAlign:
                        TextAlign.center,
                  ),
                )
              : ListView.builder(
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
                          Icons.video_library,
                        ),
                        title: Text(
                          lesson['title'] ??
                              '',
                        ),
                        subtitle: Text(
                          lesson['description'] ??
                              'No description',
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                 LessonDetailsScreen(
  lessonId: lesson['id'],
  classId: widget.classId,
  className: widget.className,
  title: lesson['title'] ?? '',
  description: lesson['description'] ?? '',
  videoUrl: lesson['video_url'],
)
                            ),
                          );
                        },
                        trailing:
                            IconButton(
                          icon:
                              const Icon(
                            Icons.delete,
                            color:
                                Colors.red,
                          ),
                          onPressed:
                              () {
                            deleteLesson(
                              lesson['id'],
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}