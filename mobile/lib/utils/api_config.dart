import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConfig {
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:5050';
    } else {
      // For Android Emulator (10.0.2.2 points to host machine)
      return 'http://10.0.2.2:5050';
    }
  }

  // Auth endpoints
  static String get loginUrl => '$baseUrl/api/auth/login';
  static String get registerUrl => '$baseUrl/api/auth/register';
  
  // User endpoints
  static String get usersUrl => '$baseUrl/api/users';
  static String get pendingInstructorsUrl => '$baseUrl/api/users/pending-instructors';
  static String approveInstructorUrl(String userId) => '$baseUrl/api/users/approve-instructor/$userId';
  static String rejectInstructorUrl(String userId) => '$baseUrl/api/users/reject-instructor/$userId';
  
  // Course endpoints
  static String get coursesUrl => '$baseUrl/api/courses';
  static String courseUrl(String courseId) => '$baseUrl/api/courses/$courseId';
  static String instructorCoursesUrl(String instructorId) => '$baseUrl/api/courses/instructor/$instructorId';
  
  // Chapter endpoints
  static String chaptersUrl(String courseId) => '$baseUrl/api/courses/$courseId/chapters';
  static String chapterUrl(String courseId, String chapterId) => '$baseUrl/api/courses/$courseId/chapters/$chapterId';
  
  // Quiz endpoints
  static String get quizzesUrl => '$baseUrl/api/quizzes';
  static String quizUrl(String quizId) => '$baseUrl/api/quizzes/$quizId';
}
