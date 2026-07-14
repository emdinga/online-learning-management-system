import 'package:flutter/material.dart';

class StudentAttendanceScreen extends StatelessWidget {
  static const routeName =
      '/student-attendance';

  final String classId;
  final String className;

  const StudentAttendanceScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '$className Attendance',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding:
                  const EdgeInsets.all(16),
              child: Column(
                children: const [
                  Icon(
                    Icons.calendar_month,
                    size: 60,
                    color: Colors.blue,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Attendance Overview',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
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
                child: _AttendanceStatCard(
                  title: 'Present',
                  value: '0',
                  icon: Icons.check_circle,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _AttendanceStatCard(
                  title: 'Absent',
                  value: '0',
                  icon: Icons.cancel,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: const [
              Expanded(
                child: _AttendanceStatCard(
                  title: 'Late',
                  value: '0',
                  icon: Icons.schedule,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _AttendanceStatCard(
                  title: 'Attendance %',
                  value: '0%',
                  icon: Icons.bar_chart,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Card(
            child: Padding(
              padding:
                  EdgeInsets.all(16),
              child: Text(
                'No attendance records available yet.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AttendanceStatCard
    extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _AttendanceStatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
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