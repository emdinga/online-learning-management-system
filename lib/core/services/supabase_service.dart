import 'package:supabase_flutter/supabase_flutter.dart';
import '../constants/app_constants.dart';
import 'dart:developer' as developer;

class SupabaseService {
  SupabaseService._();
  static final SupabaseService instance = SupabaseService._();

  Future<void> init() async {
    try {
      await Supabase.initialize(
        url: AppConstants.supabaseUrl,
        anonKey: AppConstants.supabaseAnonKey,
        authCallbackUrlHostname: 'login-callback',
        debug: true,
      );
      developer.log('Supabase initialized successfully');
    } catch (e) {
      developer.log('Supabase init error: $e', error: e);
      rethrow;
    }
  }

  SupabaseClient get client => Supabase.instance.client;

  // Test connection to Supabase
  Future<bool> testConnection() async {
    try {
      await client.from('profiles').select().limit(1);
      developer.log('Supabase connection test: SUCCESS', name: 'Supabase');
      return true;
    } catch (e) {
      developer.log('Supabase connection test FAILED: $e', name: 'Supabase', error: e);
      return false;
    }
  }
}