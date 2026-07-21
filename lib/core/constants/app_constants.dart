class AppConstants {
  // App Info
  static const String appName = 'Tutor App';
  static const String appVersion = '1.0.0';

  // API Endpoints
  static const String baseUrl = 'https://api.tutorapp.com';
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String coursesEndpoint = '/courses';
  static const String notesEndpoint = '/notes';
  static const String videosEndpoint = '/videos';
  static const String assignmentsEndpoint = '/assignments';

  

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String userTypeKey = 'user_type';

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration cacheDuration = Duration(hours: 1);

  static const supabaseUrl =
    String.fromEnvironment('SUPABASE_URL');

  static const supabaseAnonKey =
    String.fromEnvironment('SUPABASE_ANON_KEY');
}