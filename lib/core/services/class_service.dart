import 'dart:math';

import 'package:supabase_flutter/supabase_flutter.dart';

class ClassService {
  ClassService._();

  static final ClassService instance = ClassService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getClasses(
    String courseId,
  ) async {
    final user = _supabase.auth.currentUser;

    if (user == null) {
      return [];
    }

    final response = await _supabase
        .from('classes')
        .select()
        .eq('teacher_id', user.id)
        .eq('course_id', courseId)
        .order('created_at');

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> createClass({
    required String courseId,
    required String className,
  }) async {
    final user = _supabase.auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    await _supabase.from('classes').insert({
      'course_id': courseId,
      'teacher_id': user.id,
      'class_name': className,
      'class_code': _generateClassCode(),
    });
  }

  Future<void> deleteClass(
    String classId,
  ) async {
    await _supabase
        .from('classes')
        .delete()
        .eq('id', classId);
  }

  String _generateClassCode() {
    const chars =
        'ABCDEFGHJKLMNPQRSTUVWXYZ123456789';

    final random = Random();

    return List.generate(
      6,
      (_) => chars[
          random.nextInt(chars.length)],
    ).join();
  }
}