import 'package:supabase_flutter/supabase_flutter.dart';


class ResourceService {
  ResourceService._();

  static final ResourceService instance =
      ResourceService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getResources(
    String lessonId,
  ) async {
    final response = await _supabase
        .from('resources')
        .select()
        .eq('lesson_id', lessonId)
        .order('created_at');

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  Future<void> createResource({
    required String lessonId,
    required String title,
    required String fileUrl,
    String? fileType,
  }) async {
    await _supabase
        .from('resources')
        .insert({
      'lesson_id': lessonId,
      'title': title,
      'file_url': fileUrl,
      'file_type': fileType,
    });
  }

  Future<void> deleteResource(
    String resourceId,
  ) async {
    await _supabase
        .from('resources')
        .delete()
        .eq('id', resourceId);
  }
}