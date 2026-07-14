import 'package:supabase_flutter/supabase_flutter.dart';

class AssignmentService {
  AssignmentService._();

  static final AssignmentService instance =
      AssignmentService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getAssignments(
    String classId,
  ) async {
    final response = await _supabase
        .from('assignments')
        .select()
        .eq('class_id', classId)
        .order('created_at');

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  Future<void> createAssignment({
    required String classId,
    required String title,
    required String instructions,
    DateTime? dueDate,
  }) async {
    await _supabase
        .from('assignments')
        .insert({
      'class_id': classId,
      'title': title,
      'instructions': instructions,
      'due_date':
          dueDate?.toIso8601String(),
    });
  }

  Future<void> deleteAssignment(
    String assignmentId,
  ) async {
    await _supabase
        .from('assignments')
        .delete()
        .eq('id', assignmentId);
  }
}