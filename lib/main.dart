import 'package:flutter/material.dart';
import 'core/services/supabase_service.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/register_screen.dart';
import 'features/auth/screens/student_dashboard_screen.dart';
import 'features/auth/screens/tutor_dashboard_screen.dart';
import 'features/auth/screens/teacher_dashboard_screen.dart';
import 'features/auth/screens/courses_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tutor Application',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        RegisterScreen.routeName: (_) => const RegisterScreen(),
        StudentDashboardScreen.routeName: (_) => const StudentDashboardScreen(),
        TutorDashboardScreen.routeName: (_) => const TutorDashboardScreen(),
        TeacherDashboardScreen.routeName: (_) => const TeacherDashboardScreen(),
        CoursesScreen.routeName: (_) => const CoursesScreen(),
      },
    );
  }
}