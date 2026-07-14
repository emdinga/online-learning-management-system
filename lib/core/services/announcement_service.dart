import 'package:supabase_flutter/supabase_flutter.dart';

class AnnouncementService {
  AnnouncementService._();

  static final AnnouncementService instance =
      AnnouncementService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getAnnouncements(
    String classId,
  ) async {
    final response = await _supabase
        .from('announcements')
        .select()
        .eq('class_id', classId)
        .order(
          'created_at',
          ascending: false,
        );

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  Future<void> createAnnouncement({
    required String classId,
    required String title,
    required String message,
  }) async {
    await _supabase
        .from('announcements')
        .insert({
      'class_id': classId,
      'title': title,
      'message': message,
    });
  }

  Future<void> deleteAnnouncement(
    String announcementId,
  ) async {
    await _supabase
        .from('announcements')
        .delete()
        .eq('id', announcementId);
  }
}