import 'package:flutter/material.dart';

import 'student_lessons_screen.dart';
import 'student_assignments_screen.dart';
import 'student_announcements_screen.dart';
import 'student_attendance_screen.dart';
import 'student_grades_screen.dart';

class StudentClassDetailsScreen extends StatelessWidget {
  static const routeName =
      '/student-class-details';

  final String classId;
  final String className;
  final String classCode;

  const StudentClassDetailsScreen({
    super.key,
    required this.classId,
    required this.className,
    required this.classCode,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _MenuItem(
        title: 'Lessons',
        icon: Icons.video_library,
        color: Colors.blue,
      ),
      _MenuItem(
        title: 'Assignments',
        icon: Icons.assignment,
        color: Colors.orange,
      ),
      _MenuItem(
        title: 'Announcements',
        icon: Icons.campaign,
        color: Colors.green,
      ),
 
      _MenuItem(
        title: 'Attendance',
        icon: Icons.calendar_month,
        color: Colors.purple,
      ),
      _MenuItem(
        title: 'Grades',
        icon: Icons.grade,
        color: Colors.red,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(className),
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          16,
        ),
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
                      className,
                      style: Theme.of(
                        context,
                      )
                          .textTheme
                          .titleLarge,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      'Class Code: $classCode',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Expanded(
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.4,
                ),
                itemBuilder:
                    (context, index) {
                  final item =
                      items[index];

                  return Card(
                    child: InkWell(
                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),
                      onTap: () {
                        switch (
                          item.title
                        ) {
                          case 'Lessons':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentLessonsScreen(
                                  classId:
                                      classId,
                                  className:
                                      className,
                                ),
                              ),
                            );
                            break;

                          case 'Assignments':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentAssignmentsScreen(
                                  classId:
                                      classId,
                                  className:
                                      className,
                                ),
                              ),
                            );
                            break;

                          case 'Announcements':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentAnnouncementsScreen(
                                  classId:
                                      classId,
                                  className:
                                      className,
                                ),
                              ),
                            );
                            break;


                          case 'Attendance':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentAttendanceScreen(
                                  classId:
                                      classId,
                                  className:
                                      className,
                                ),
                              ),
                            );
                            break;

                          case 'Grades':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentGradesScreen(
                                  classId:
                                      classId,
                                  className:
                                      className,
                                ),
                              ),
                            );
                            break;
                        }
                      },
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,
                        children: [
                          Icon(
                            item.icon,
                            size: 36,
                            color:
                                item.color,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            item.title,
                            textAlign:
                                TextAlign
                                    .center,
                            style:
                                const TextStyle(
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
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