import 'package:flutter/material.dart';

class TutorDashboardScreen extends StatelessWidget {
  static const routeName = '/tutor-dashboard';

  const TutorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tutor Dashboard'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome Tutor!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            const Text('Manage your students and content.'),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 4 / 3,
                children: const [
                  _CardTile(
                    title: 'My Students',
                    icon: Icons.people,
                    color: Color(0xFF6C63FF),
                  ),
                  _CardTile(
                    title: 'Courses',
                    icon: Icons.school,
                    color: Color(0xFF00D084),
                  ),
                  _CardTile(
                    title: 'Assignments',
                    icon: Icons.assignment,
                    color: Color(0xFF00A8E8),
                  ),
                  _CardTile(
                    title: 'Analytics',
                    icon: Icons.bar_chart,
                    color: Color(0xFFFF9F1C),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _CardTile({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withValues(alpha: 0.12),
      child: InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 32, color: color),
              const Spacer(),
              Text(
                title,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}