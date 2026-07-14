import 'package:flutter/material.dart';

import '../../auth/screens/resources_screen.dart';
import '../../auth/screens/assignments_screen.dart';

class StudentLessonDetailsScreen
    extends StatelessWidget {
  static const routeName =
      '/student-lesson-details';

  final String lessonId;
  final String classId;
  final String className;
  final String title;
  final String description;
  final String? videoUrl;

  const StudentLessonDetailsScreen({
    super.key,
    required this.lessonId,
    required this.classId,
    required this.className,
    required this.title,
    required this.description,
    this.videoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                  16,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(
                        context,
                      )
                          .textTheme
                          .titleLarge,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(description),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              'Lesson Video',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium,
            ),

            const SizedBox(
              height: 10,
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.play_circle,
                ),
                title: const Text(
                  'Watch Video',
                ),
                subtitle: Text(
                  videoUrl == null ||
                          videoUrl!
                              .isEmpty
                      ? 'No video available'
                      : videoUrl!,
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              'Resources',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium,
            ),

            const SizedBox(
              height: 10,
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.folder,
                ),
                title: const Text(
                  'Lesson Resources',
                ),
                subtitle: const Text(
                  'View lesson files and materials',
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ResourcesScreen(
                        lessonId: lessonId,
                        lessonTitle: title,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              'Assignments',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium,
            ),

            const SizedBox(
              height: 10,
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.assignment,
                ),
                title: const Text(
                  'Assignments',
                ),
                subtitle: const Text(
                  'View class assignments',
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          AssignmentsScreen(
                        classId: classId,
                        className: className,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                  16,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: const [
                    Text(
                      'My Progress',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      'Lesson Status: Not Started',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}