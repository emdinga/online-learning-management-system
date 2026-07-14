import 'dart:developer' as developer;
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  final SupabaseClient _supabase = Supabase.instance.client;

  Future<bool> register({
    required String email,
    required String password,
    required String role,
    required String fullName,
    required String phone,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'role': role,
        },
      );

      developer.log(
        'Signup successful: ${response.user?.id}',
        name: 'AuthService',
      );

      return response.user != null;
    } on AuthException catch (e) {
      developer.log(
        'Registration AuthException: ${e.message}',
        name: 'AuthService',
        error: e,
      );

      return false;
    } catch (e) {
      developer.log(
        'Registration error: $e',
        name: 'AuthService',
        error: e,
      );

      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      developer.log(
        'Login successful: ${response.user?.email}',
        name: 'AuthService',
      );

      return response.user != null;
    } on AuthException catch (e) {
      developer.log(
        'Login AuthException: ${e.message}',
        name: 'AuthService',
        error: e,
      );

      return false;
    } catch (e) {
      developer.log(
        'Login error: $e',
        name: 'AuthService',
        error: e,
      );

      return false;
    }
  }

  Future<void> logout() async {
    try {
      await _supabase.auth.signOut();

      developer.log(
        'User logged out successfully',
        name: 'AuthService',
      );
    } catch (e) {
      developer.log(
        'Logout error: $e',
        name: 'AuthService',
        error: e,
      );
    }
  }

  User? get currentUser => _supabase.auth.currentUser;

  Session? get currentSession => _supabase.auth.currentSession;

  bool get isLoggedIn => currentSession != null;
}