import 'package:flutter/material.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/student_dashboard_service.dart';

import '../../auth/screens/login_screen.dart';
import 'student_classes_screen.dart';
import 'messages_screen.dart';
import 'profile_screen.dart';

class StudentDashboardScreen extends StatefulWidget {
  static const routeName = '/student-dashboard';

  const StudentDashboardScreen({
    super.key,
  });

  @override
  State<StudentDashboardScreen> createState() =>
      _StudentDashboardScreenState();
}

class _StudentDashboardScreenState
    extends State<StudentDashboardScreen> {
  int classes = 0;
  int assignments = 0;
  int announcements = 0;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    try {
      final classCount =
          await StudentDashboardService.instance
              .getClassCount();

      final assignmentCount =
          await StudentDashboardService.instance
              .getAssignmentCount();

      final announcementCount =
          await StudentDashboardService.instance
              .getAnnouncementCount();

      if (!mounted) return;

      setState(() {
        classes = classCount;
        assignments = assignmentCount;
        announcements = announcementCount;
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
    final items = [
      _DashboardItem(
        title: 'My Classes',
        icon: Icons.groups,
        color: Colors.blue,
      ),
      _DashboardItem(
        title: 'Assignments',
        icon: Icons.assignment,
        color: Colors.orange,
      ),
      _DashboardItem(
        title: 'Announcements',
        icon: Icons.campaign,
        color: Colors.green,
      ),
      _DashboardItem(
        title: 'Messages',
        icon: Icons.chat,
        color: Colors.purple,
      ),
      _DashboardItem(
        title: 'Grades',
        icon: Icons.grade,
        color: Colors.red,
      ),
      _DashboardItem(
        title: 'Profile',
        icon: Icons.person,
        color: Colors.teal,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Student Dashboard',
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

              if (!context.mounted) return;

              Navigator.pushNamedAndRemoveUntil(
                context,
                LoginScreen.routeName,
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 700,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(
                    16,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome Student',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge,
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      const Text(
                        'Access your classes, assignments, announcements and grades.',
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              title: 'Classes',
                              value: classes.toString(),
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                            child: _StatCard(
                              title: 'Assignments',
                              value:
                                  assignments.toString(),
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                            child: _StatCard(
                              title: 'Announcements',
                              value:
                                  announcements.toString(),
                            ),
                          ),
                        ],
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
                            childAspectRatio: 1.5,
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
                                    case 'My Classes':
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) =>
                                                  const StudentClassesScreen(),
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

                                    case 'Profile':
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) =>
                                                  const ProfileScreen(),
                                        ),
                                      );
                                      break;

                                    case 'Assignments':
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Open a class first, then select Assignments.',
                                          ),
                                        ),
                                      );
                                      break;

                                    case 'Announcements':
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Open a class first, then select Announcements.',
                                          ),
                                        ),
                                      );
                                      break;

                                    case 'Grades':
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Open a class first, then select Grades.',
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
                                      size: 34,
                                      color:
                                          item.color,
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    Text(
                                      item.title,
                                      textAlign:
                                          TextAlign.center,
                                      style:
                                          const TextStyle(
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
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 4,
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}