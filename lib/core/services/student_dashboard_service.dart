import 'package:supabase_flutter/supabase_flutter.dart';

class StudentDashboardService {
  StudentDashboardService._();

  static final StudentDashboardService instance =
      StudentDashboardService._();

  final _supabase = Supabase.instance.client;

  /// Current logged in student
  String get currentUserId =>
      _supabase.auth.currentUser!.id;

  /// ===============================
  /// MY CLASSES
  /// ===============================
  Future<List<Map<String, dynamic>>> getMyClasses() async {
    final response = await _supabase
        .from('class_students')
        .select('''
          id,
          class_id,
          classes (
            id,
            class_name,
            class_code,
            courses (
              id,
              title,
              description
            )
          )
        ''')
        .eq(
          'student_id',
          currentUserId,
        );

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  /// ===============================
  /// MY ASSIGNMENTS
  /// ===============================
  Future<List<Map<String, dynamic>>> getMyAssignments() async {
    final classes = await _supabase
        .from('class_students')
        .select('class_id')
        .eq(
          'student_id',
          currentUserId,
        );

    final classIds = classes
        .map(
          (item) => item['class_id'],
        )
        .toList();

    if (classIds.isEmpty) {
      return [];
    }

    final response = await _supabase
        .from('assignments')
        .select()
        .in_(
          'class_id',
          classIds,
        )
        .order(
          'due_date',
          ascending: true,
        );

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  /// ===============================
  /// MY ANNOUNCEMENTS
  /// ===============================
  Future<List<Map<String, dynamic>>>
      getMyAnnouncements() async {
    final classes = await _supabase
        .from('class_students')
        .select('class_id')
        .eq(
          'student_id',
          currentUserId,
        );

    final classIds = classes
        .map(
          (item) => item['class_id'],
        )
        .toList();

    if (classIds.isEmpty) {
      return [];
    }

    final response = await _supabase
        .from('announcements')
        .select()
        .in_(
          'class_id',
          classIds,
        )
        .order(
          'created_at',
          ascending: false,
        );

    return List<Map<String, dynamic>>.from(
      response,
    );
  }

  /// ===============================
  /// DASHBOARD COUNTS
  /// ===============================
  Future<int> getClassCount() async {
    final classes = await _supabase
        .from('class_students')
        .select()
        .eq(
          'student_id',
          currentUserId,
        );

    return classes.length;
  }

  Future<int> getAssignmentCount() async {
    final assignments =
        await getMyAssignments();

    return assignments.length;
  }

  Future<int> getAnnouncementCount() async {
    final announcements =
        await getMyAnnouncements();

    return announcements.length;
  }

  /// ===============================
  /// RECENT ANNOUNCEMENTS
  /// ===============================
  Future<List<Map<String, dynamic>>>
      getRecentAnnouncements() async {
    final announcements =
        await getMyAnnouncements();

    if (announcements.length <= 5) {
      return announcements;
    }

    return announcements.take(5).toList();
  }
}