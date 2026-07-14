import 'package:flutter/material.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/dashboard_service.dart';
import 'courses_screen.dart';
import 'login_screen.dart';
import 'messages_screen.dart';
import 'teacher_students_screen.dart';

class TeacherDashboardScreen extends StatefulWidget {
  static const routeName = '/teacher-dashboard';

  const TeacherDashboardScreen({
    super.key,
  });

  @override
  State<TeacherDashboardScreen> createState() =>
      _TeacherDashboardScreenState();
}

class _TeacherDashboardScreenState
    extends State<TeacherDashboardScreen> {
  int courses = 0;
  int classes = 0;
  int students = 0;

  bool loading = true;

  final items = [
    const _DashboardItem(
      title: 'Courses',
      icon: Icons.menu_book,
      color: Colors.blue,
    ),
    const _DashboardItem(
      title: 'Classes',
      icon: Icons.groups,
      color: Colors.green,
    ),
    const _DashboardItem(
      title: 'Students',
      icon: Icons.people,
      color: Colors.indigo,
    ),
    const _DashboardItem(
      title: 'Messages',
      icon: Icons.chat,
      color: Colors.deepPurple,
    ),
  ];

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    try {
      final courseCount =
          await DashboardService.instance
              .getCourseCount();

      final classCount =
          await DashboardService.instance
              .getClassCount();

      final studentCount =
          await DashboardService.instance
              .getStudentCount();

      if (!mounted) return;

      setState(() {
        courses = courseCount;
        classes = classCount;
        students = studentCount;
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
            'Failed to load dashboard: $e',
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
          'Teacher Dashboard',
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.logout,
            ),
            tooltip: 'Logout',
            onPressed: () async {
              await AuthService.instance.logout();

              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  LoginScreen.routeName,
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(
                  maxWidth: 700,
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome Teacher',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge,
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      const Text(
                        'Manage courses, classes, lessons and students.',
                      ),
                      const SizedBox(
                        height: 16,
                      ),

                      Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              title: 'Courses',
                              value:
                                  courses.toString(),
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                            child: _StatCard(
                              title: 'Classes',
                              value:
                                  classes.toString(),
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                            child: _StatCard(
                              title: 'Students',
                              value:
                                  students.toString(),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      Expanded(
                        child: GridView.builder(
                          itemCount:
                              items.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing:
                                10,
                            mainAxisSpacing:
                                10,
                            childAspectRatio:
                                1.5,
                          ),
                          itemBuilder:
                              (context, index) {
                            final item =
                                items[index];

                            return Card(
                              elevation: 2,
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                  12,
                                ),
                              ),
                              child: InkWell(
                                borderRadius:
                                    BorderRadius.circular(
                                  12,
                                ),
                                onTap: () {
                                  switch (
                                      item.title) {
                                    case 'Courses':
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) =>
                                                  const CoursesScreen(),
                                        ),
                                      );
                                      break;

                                    case 'Classes':
                                      ScaffoldMessenger.of(
                                              context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content:
                                              Text(
                                            'Open a course first, then select a class.',
                                          ),
                                        ),
                                      );
                                      break;

                                    case 'Students':
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) =>
                                                  const TeacherStudentsScreen(),
                                        ),
                                      );
                                      break;

                                    case 'Messages':
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) =>
                                                  const MessagesScreen(),
                                        ),
                                      );
                                      break;
                                  }
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.all(
                                    10,
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment
                                            .center,
                                    children: [
                                      Icon(
                                        item.icon,
                                        size:
                                            32,
                                        color:
                                            item.color,
                                      ),
                                      const SizedBox(
                                        height:
                                            8,
                                      ),
                                      Text(
                                        item
                                            .title,
                                        textAlign:
                                            TextAlign
                                                .center,
                                        style:
                                            const TextStyle(
                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

class _DashboardItem {
  final String title;
  final IconData icon;
  final Color color;

  const _DashboardItem({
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
      elevation: 1,
      child: Padding(
        padding:
            const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 8,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 4,
            ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}