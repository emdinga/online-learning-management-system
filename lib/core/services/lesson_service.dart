import 'package:supabase_flutter/supabase_flutter.dart';

class LessonService {
  LessonService._();

  static final LessonService instance =
      LessonService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getLessons(
    String classId,
  ) async {
    final response = await _supabase
        .from('lessons')
        .select()
        .eq('class_id', classId)
        .order('created_at');

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  Future<void> createLesson({
    required String classId,
    required String title,
    String? description,
    String? videoUrl,
  }) async {
    await _supabase.from('lessons').insert({
      'class_id': classId,
      'title': title,
      'description': description,
      'video_url': videoUrl,
    });
  }

  Future<void> deleteLesson(
    String lessonId,
  ) async {
    await _supabase
        .from('lessons')
        .delete()
        .eq('id', lessonId);
  }

  Future<int> getLessonCount(
    String classId,
  ) async {
    final response = await _supabase
        .from('lessons')
        .select('id')
        .eq('class_id', classId);

    return response.length;
  }
}