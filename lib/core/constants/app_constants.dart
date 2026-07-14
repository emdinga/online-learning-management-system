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

  // DB connection
  static const String supabaseUrl = 'https://oqeowyoowcxyylopebny.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9xZW93eW9vd2N4eXlsb3BlYm55Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODI5OTc2MzgsImV4cCI6MjA5ODU3MzYzOH0.QaI0pp5IWZMOQibRT1YejO1rTjklIb9AUr0CChL5G-k';

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String userTypeKey = 'user_type';

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration cacheDuration = Duration(hours: 1);
}