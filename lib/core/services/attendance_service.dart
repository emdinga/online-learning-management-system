import 'package:supabase_flutter/supabase_flutter.dart';

class AttendanceService {
  AttendanceService._();

  static final AttendanceService instance =
      AttendanceService._();

  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getStudentsForClass(
    String classId,
  ) async {
    final response = await _supabase
        .from('class_students')
        .select('''
          student_id,
          profiles!class_students_student_id_fkey(
            id,
            full_name,
            email
          )
        ''')
        .eq('class_id', classId);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> saveAttendance({
    required String classId,
    required String studentId,
    required bool present,
  }) async {
    final today =
        DateTime.now().toIso8601String().split('T')[0];

    await _supabase.from('attendance').upsert({
      'class_id': classId,
      'student_id': studentId,
      'attendance_date': today,
      'present': present,
    });
  }

  Future<Map<String, bool>> getTodayAttendance(
    String classId,
  ) async {
    final today =
        DateTime.now().toIso8601String().split('T')[0];

    final response = await _supabase
        .from('attendance')
        .select()
        .eq('class_id', classId)
        .eq('attendance_date', today);

    final Map<String, bool> result = {};

    for (final row in response) {
      result[row['student_id']] =
          row['present'] ?? false;
    }

    return result;
  }
}