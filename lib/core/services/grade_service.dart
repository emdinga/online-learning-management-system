import 'package:supabase_flutter/supabase_flutter.dart';

class GradeService {
  GradeService._();

  static final GradeService instance =
      GradeService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>>
      getStudentGrades() async {
    final user =
        _supabase.auth.currentUser;

    if (user == null) {
      return [];
    }

    final response = await _supabase
        .from('assignment_submissions')
        .select('''
          id,
          grade,
          feedback,
          submitted_at,
          assignments (
            id,
            title
          )
        ''')
        .eq(
          'student_id',
          user.id,
        )
        .not(
          'grade',
          'is',
          null,
        )
        .order(
          'submitted_at',
          ascending: false,
        );

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  Future<double> getAverageGrade() async {
    final grades =
        await getStudentGrades();

    if (grades.isEmpty) {
      return 0;
    }

    double total = 0;

    for (final grade in grades) {
      total +=
          (grade['grade'] ?? 0)
              .toDouble();
    }

    return total / grades.length;
  }
}