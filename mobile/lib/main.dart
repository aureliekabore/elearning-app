import 'package:flutter/material.dart';
import 'screens/clean_home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/courses_screen.dart';
import 'screens/course_detail_screen.dart';
import 'screens/instructor_profile_screen.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/instructor_dashboard_screen.dart';
import 'screens/instructor_courses_screen.dart';
import 'screens/chapter_detail_screen.dart';
import 'screens/feature_page_screen.dart';
import 'screens/certified_degree_screen.dart';
import 'screens/student_dashboard_screen.dart';
import 'screens/specifications_screen.dart';
import 'screens/modern_quiz_screen.dart';
import 'screens/create_course_screen.dart';
import 'screens/expert_path_screen.dart';
import 'screens/instructor_requests_screen.dart';
import 'screens/ai_assistant_screen.dart';
import 'components/main_navigation.dart';
import 'screens/splash_screen.dart';
import 'screens/new_register_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'utils/role_guard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Learning App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        primaryColor: const Color(0xFF00BCD4),
        scaffoldBackgroundColor: const Color(0xFFF5FAFF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00BCD4),
          primary: const Color(0xFF00BCD4),
          secondary: const Color(0xFF1976D2),
        ),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF042444),
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF042444),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00BCD4),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 14,
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF042444),
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Color(0xFF6B7A90),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const CleanHomeScreen(),
        '/ai_assistant': (context) => RoleGuard(
          allowedRoles: ['student', 'instructor', 'admin'],
          redirectRoute: '/',
          child: const AIAssistantScreen(),
        ),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const NewRegisterScreen(),
        '/main_navigation': (context) => const MainNavigation(),
        '/student_dashboard': (context) => RoleGuard(
          allowedRoles: ['student', 'instructor', 'admin'],
          redirectRoute: '/',
          child: const StudentDashboardScreen(),
        ),
        '/instructor': (context) => const InstructorProfileScreen(),
        '/dashboard': (context) => const DashboardWrapper(),
        '/admin_dashboard': (context) => RoleGuard(
          allowedRoles: ['admin'],
          redirectRoute: '/',
          child: const AdminDashboardScreen(),
        ),
        '/instructor_requests': (context) => RoleGuard(
          allowedRoles: ['admin'],
          redirectRoute: '/',
          child: const InstructorRequestsScreen(),
        ),
        '/instructor_dashboard': (context) => RoleGuard(
          allowedRoles: ['instructor', 'admin'],
          redirectRoute: '/',
          child: const InstructorDashboardScreen(),
        ),
        '/instructor_courses': (context) => RoleGuard(
          allowedRoles: ['instructor', 'admin'],
          redirectRoute: '/',
          child: const InstructorCoursesScreen(),
        ),
        '/create_course': (context) => RoleGuard(
          allowedRoles: ['instructor', 'admin'],
          redirectRoute: '/',
          child: const CreateCourseScreen(),
        ),
        '/specifications': (context) => const SpecificationsScreen(),
        '/certified-degree': (context) => const CertifiedDegreeScreen(),
        '/expert-courses': (context) => ExpertPathScreen(),
        '/quality-education': (context) => FeaturePageScreen(
              title: 'Quality Education',
              description: 'High-quality content with interactive lessons and real-world projects.',
              icon: '🏆',
            ),
        '/community-support': (context) => FeaturePageScreen(
              title: 'Community Support',
              description: 'Join a vibrant community of learners and get help when you need it.',
              icon: '👥',
            ),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/courses') {
          final args = settings.arguments;
          final String? category = (args is String) ? args : null;
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => CoursesScreen(initialCategory: category),
          );
        }
        if (settings.name == '/course_detail') {
          final args = settings.arguments;
          final String courseId = (args is String) ? args : '';
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => CourseDetailScreen(courseId: courseId),
          );
        }
        if (settings.name == '/chapter_detail') {
          final args = settings.arguments;
          final Map<dynamic, dynamic> safeArgs = (args is Map) ? args : {};
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => ChapterDetailScreen(
              courseId: (safeArgs['courseId'] ?? '').toString(),
              chapterIndex: (safeArgs['chapterIndex'] is int) ? safeArgs['chapterIndex'] as int : 0,
              chapterData: (safeArgs['chapterData'] is Map) ? safeArgs['chapterData'] as Map : null,
            ),
          );
        }
        if (settings.name == '/feature_detail') {
          final Map<dynamic, dynamic> args = (settings.arguments as Map?) ?? {};
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => FeaturePageScreen(
              title: (args['title'] ?? 'Module Detail').toString(),
              description: (args['description'] ?? '').toString(),
              icon: (args['icon'] ?? '📖').toString(),
            ),
          );
        }
        return null;
      },
    );
  }
}
class DashboardWrapper extends StatelessWidget {
  const DashboardWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _getRole(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        final role = snapshot.data ?? 'student';

        if (role == 'admin') return const AdminDashboardScreen();
        if (role == 'instructor') return const InstructorDashboardScreen();
        return const StudentDashboardScreen();
      },
    );
  }

  Future<String> _getRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('userRole') ?? 'student';
  }
}