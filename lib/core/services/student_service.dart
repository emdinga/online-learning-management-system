import 'package:supabase_flutter/supabase_flutter.dart';

class StudentService {
  StudentService._();

  static final StudentService instance =
      StudentService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getClassStudents(
    String classId,
  ) async {
    final response = await _supabase
        .from('class_students')
        .select('''
          id,
          student_id,
          profiles (
            id,
            email,
            full_name
          )
        ''')
        .eq('class_id', classId);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<List<Map<String, dynamic>>>
      getAvailableStudents() async {
    final response = await _supabase
        .from('profiles')
        .select(
          'id, email, full_name',
        )
        .eq('role', 'student')
        .order('email');

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> addStudentToClass({
    required String classId,
    required String studentId,
  }) async {
    await _supabase.from(
      'class_students',
    ).insert({
      'class_id': classId,
      'student_id': studentId,
    });
  }

  Future<void> removeStudent(
    String enrollmentId,
  ) async {
    await _supabase
        .from('class_students')
        .delete()
        .eq('id', enrollmentId);
  }

  Future<int> getStudentCount(
    String classId,
  ) async {
    final response = await _supabase
        .from('class_students')
        .select()
        .eq('class_id', classId);

    return response.length;
  }

  Future<List<Map<String, dynamic>>> getStudents(
  String classId,
) async {
  final response = await _supabase
      .from('class_students')
      .select('''
        id,
        student_id,
        profiles (
          id,
          email,
          full_name
        )
      ''')
      .eq('class_id', classId);

  final students =
      List<Map<String, dynamic>>.from(response);

  return students.map((student) {
    final profile =
        student['profiles'] as Map<String, dynamic>?;

    return {
      'id': profile?['id'],
      'email': profile?['email'],
      'full_name': profile?['full_name'],
      'average_grade': 0,
    };
  }).toList();
}
}