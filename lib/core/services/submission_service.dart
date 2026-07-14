import 'package:supabase_flutter/supabase_flutter.dart';

class SubmissionService {
  SubmissionService._();

  static final SubmissionService instance =
      SubmissionService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>>
      getSubmissions(
    String assignmentId,
  ) async {
    final response = await _supabase
        .from('assignment_submissions')
        .select('''
          *,
          profiles(
            id,
            full_name,
            email
          )
        ''')
        .eq('assignment_id', assignmentId)
        .order('submitted_at');

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  Future<void> gradeSubmission({
    required String submissionId,
    required int grade,
    required String feedback,
  }) async {
    await _supabase
        .from('assignment_submissions')
        .update({
      'grade': grade,
      'feedback': feedback,
    }).eq('id', submissionId);
  }

  Future<int> getSubmissionCount(
  String assignmentId,
) async {
  final result = await _supabase
      .from('assignment_submissions')
      .select()
      .eq('assignment_id', assignmentId);

  return result.length;
}

Future<int> getGradedCount(
  String assignmentId,
) async {
  final result = await _supabase
      .from('assignment_submissions')
      .select()
      .eq('assignment_id', assignmentId)
      .not('grade', 'is', null);

  return result.length;
}
}