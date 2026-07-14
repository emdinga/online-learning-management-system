import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardService {
  DashboardService._();

  static final DashboardService instance =
      DashboardService._();

  final _supabase = Supabase.instance.client;

  Future<int> getCourseCount() async {
    final result = await _supabase
        .from('courses')
        .select();

    return result.length;
  }

  Future<int> getClassCount() async {
    final result = await _supabase
        .from('classes')
        .select();

    return result.length;
  }

  Future<int> getStudentCount() async {
    final result = await _supabase
        .from('profiles')
        .select()
        .eq('role', 'student');

    return result.length;
  }
}