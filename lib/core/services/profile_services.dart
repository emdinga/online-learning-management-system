import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileService {
  ProfileService._();

  static final ProfileService instance = ProfileService._();

  final SupabaseClient _supabase = Supabase.instance.client;

  Future<String?> getCurrentRole() async {
    final user = _supabase.auth.currentUser;

    if (user == null) return null;

    final profile = await _supabase
        .from('profiles')
        .select('role')
        .eq('id', user.id)
        .single();

    return profile['role'] as String?;
  }

  Future<Map<String, dynamic>?> getCurrentProfile() async {
    final user = _supabase.auth.currentUser;

    if (user == null) return null;

    return await _supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .single();
  }

  Future<void> updateProfile({
  required String fullName,
  required String phone,
}) async {
  final user = _supabase.auth.currentUser;

  if (user == null) {
    throw Exception('User not logged in');
  }

  await _supabase
      .from('profiles')
      .update({
        'full_name': fullName,
        'phone': phone,
      })
      .eq('id', user.id);
}
}