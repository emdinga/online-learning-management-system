import 'package:flutter/material.dart';

import 'students_screen.dart';
import 'attendance_screen.dart';
import 'lessons_screen.dart';
import 'assignments_screen.dart';
import 'grades_screen.dart';
import 'announcements_screen.dart';

class ClassDetailsScreen extends StatelessWidget {
  static const routeName = '/class-details';

  final String classId;
  final String className;
  final String classCode;

  const ClassDetailsScreen({
    super.key,
    required this.classId,
    required this.className,
    required this.classCode,
  });

  @override
  Widget build(BuildContext context) {
    final modules = [
      _MenuItem(
        title: 'Students',
        icon: Icons.people,
        color: Colors.blue,
      ),
      _MenuItem(
        title: 'Attendance',
        icon: Icons.fact_check,
        color: Colors.green,
      ),
      _MenuItem(
        title: 'Lessons',
        icon: Icons.video_library,
        color: Colors.orange,
      ),
      _MenuItem(
        title: 'Assignments',
        icon: Icons.assignment,
        color: Colors.red,
      ),
      _MenuItem(
        title: 'Grades',
        icon: Icons.grade,
        color: Colors.purple,
      ),
      _MenuItem(
        title: 'Announcements',
        icon: Icons.campaign,
        color: Colors.teal,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(className),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(
                      Icons.groups,
                      size: 50,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      className,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.blue,
                        ),
                        borderRadius:
                            BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Class Code: ',
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                          Text(
                            classCode,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: const [
                Expanded(
                  child: _StatCard(
                    title: 'Students',
                    value: '0',
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _StatCard(
                    title: 'Lessons',
                    value: '0',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: const [
                Expanded(
                  child: _StatCard(
                    title: 'Assignments',
                    value: '0',
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _StatCard(
                    title: 'Announcements',
                    value: '0',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Class Modules',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium,
              ),
            ),

            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              itemCount: modules.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.4,
              ),
              itemBuilder: (context, index) {
                final item = modules[index];

                return Card(
                  child: InkWell(
                    borderRadius:
                        BorderRadius.circular(12),
                    onTap: () {
                      switch (item.title) {
                        case 'Students':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  StudentsScreen(
                                classId: classId,
                                className: className,
                              ),
                            ),
                          );
                          break;

                        case 'Attendance':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AttendanceScreen(
                                classId: classId,
                                className: className,
                              ),
                            ),
                          );
                          break;

                        case 'Lessons':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  LessonsScreen(
                                classId: classId,
                                className: className,
                              ),
                            ),
                          );
                          break;

                        case 'Assignments':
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
                          break;

                        case 'Grades':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  GradesScreen(
                                classId: classId,
                                className: className,
                              ),
                            ),
                          );
                          break;

                        case 'Announcements':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AnnouncementsScreen(
                                classId: classId,
                                className: className,
                              ),
                            ),
                          );
                          break;
                      }
                    },
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          item.icon,
                          size: 40,
                          color: item.color,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recent Activity',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'No activity available yet.',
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

class _MenuItem {
  final String title;
  final IconData icon;
  final Color color;

  const _MenuItem({
    required this.title,
    required this.icon,
    required this.color,
  });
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
        padding: const EdgeInsets.symmetric(
          vertical: 16,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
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