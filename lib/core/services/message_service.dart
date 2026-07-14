import 'package:supabase_flutter/supabase_flutter.dart';

class MessageService {
  MessageService._();

  static final MessageService instance =
      MessageService._();

  final _supabase = Supabase.instance.client;

  /// Current logged-in user ID
  String get currentUserId =>
      _supabase.auth.currentUser!.id;

  /// Inbox messages
  Future<List<Map<String, dynamic>>>
      getInboxMessages() async {
    final response = await _supabase
        .from('messages')
        .select('''
          *,
          sender:sender_id (
            id,
            full_name,
            email
          )
        ''')
        .eq(
          'receiver_id',
          currentUserId,
        )
        .order(
          'created_at',
          ascending: false,
        );

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  /// Sent messages
  Future<List<Map<String, dynamic>>>
      getSentMessages() async {
    final response = await _supabase
        .from('messages')
        .select('''
          *,
          receiver:receiver_id (
            id,
            full_name,
            email
          )
        ''')
        .eq(
          'sender_id',
          currentUserId,
        )
        .order(
          'created_at',
          ascending: false,
        );

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  /// Send a message
  Future<void> sendMessage({
    required String receiverId,
    required String message,
  }) async {
    await _supabase.from('messages').insert({
      'sender_id': currentUserId,
      'receiver_id': receiverId,
      'message': message,
    });
  }

  /// Delete a message
  Future<void> deleteMessage(
    String messageId,
  ) async {
    await _supabase
        .from('messages')
        .delete()
        .eq('id', messageId);
  }

  /// Get all teachers
  Future<List<Map<String, dynamic>>>
      getTeachers() async {
    final response = await _supabase
        .from('profiles')
        .select(
          'id, full_name, email',
        )
        .eq('role', 'teacher')
        .order('full_name');

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  /// Get all students
  Future<List<Map<String, dynamic>>>
      getStudents() async {
    final response = await _supabase
        .from('profiles')
        .select(
          'id, full_name, email',
        )
        .eq('role', 'student')
        .order('full_name');

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  /// Get user profile
  Future<Map<String, dynamic>?>
      getProfile(String userId) async {
    final response = await _supabase
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();

    return response;
  }
}