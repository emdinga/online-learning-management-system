import 'package:flutter/material.dart';

import 'resources_screen.dart';
import 'assignments_screen.dart';

class LessonDetailsScreen extends StatelessWidget {
  static const routeName = '/lesson-details';

  final String lessonId;
  final String classId;
  final String className;
  final String title;
  final String description;
  final String? videoUrl;

  const LessonDetailsScreen({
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
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(description),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.play_circle,
                ),
                title: const Text(
                  'Video',
                ),
                subtitle: Text(
                  videoUrl == null ||
                          videoUrl!.isEmpty
                      ? 'No video attached'
                      : videoUrl!,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Resources',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium,
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.folder,
                ),
                title: const Text(
                  'Resources',
                ),
                subtitle: const Text(
                  'Manage lesson resources',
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

            const SizedBox(height: 20),

            Text(
              'Assignments',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium,
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.assignment,
                ),
                title: const Text(
                  'Assignments',
                ),
                subtitle: const Text(
                  'Manage assignments',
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

            const SizedBox(height: 20),

            Text(
              'Student Progress',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium,
            ),

            const SizedBox(height: 10),

            Row(
              children: const [
                Expanded(
                  child: _StatCard(
                    title: 'Completed',
                    value: '0',
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _StatCard(
                    title: 'Pending',
                    value: '0',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Recent Activity',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'No activity yet',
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

class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(title),
          ],
        ),
      ),
    );
  }
}