import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

class StorageService {
  StorageService._();
  static final StorageService instance = StorageService._();

  SharedPreferences? _prefs;

  final _supabase = Supabase.instance.client;


   Future<String> uploadLessonFile({
    required File file,
    required String fileName,
  }) async {
    final path =
        'resources/${DateTime.now().millisecondsSinceEpoch}_$fileName';

    await _supabase.storage
        .from('lesson-resources')
        .upload(
          path,
          file,
        );

    return _supabase.storage
        .from('lesson-resources')
        .getPublicUrl(path);
  }

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<bool> saveString(String key, String value) async {
    await init();
    return _prefs?.setString(key, value) ?? false;
  }

  String? getString(String key) {
    return _prefs?.getString(key);
  }

  Future<bool> remove(String key) async {
    await init();
    return _prefs?.remove(key) ?? false;
  }

  Future<bool> clear() async {
    await init();
    return _prefs?.clear() ?? false;
  }
}