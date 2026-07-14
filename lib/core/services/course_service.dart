import 'package:supabase_flutter/supabase_flutter.dart';

class CourseService {
  CourseService._();

  static final CourseService instance = CourseService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getCourses() async {
    final user = _supabase.auth.currentUser;

    if (user == null) return [];

    final response = await _supabase
        .from('courses')
        .select()
        .eq('teacher_id', user.id)
        .order('created_at');

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> createCourse({
    required String title,
    String? description,
  }) async {
    final user = _supabase.auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    await _supabase.from('courses').insert({
      'teacher_id': user.id,
      'title': title,
      'description': description,
    });
  }

  Future<void> deleteCourse(String courseId) async {
    await _supabase
        .from('courses')
        .delete()
        .eq('id', courseId);
  }
}