import 'package:flutter/material.dart';
import '../utils/auth_service.dart';
import '../screens/student_home_screen.dart';
import '../screens/courses_screen.dart';
import '../screens/quiz_list_screen.dart';
import '../screens/student_profile_screen.dart';
import '../screens/instructor_home_screen.dart';
import '../screens/instructor_courses_screen.dart';
import '../screens/instructor_students_screen.dart';
import '../screens/instructor_profile_screen.dart';
import '../screens/admin_dashboard_screen.dart';
import '../screens/admin_users_screen.dart';
import '../screens/admin_courses_screen.dart';
import '../screens/instructor_requests_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  String? _userRole;

  @override
  void initState() {
    super.initState();
    _loadUserRole();
  }

  Future<void> _loadUserRole() async {
    final role = await AuthService.getUserRole();
    setState(() {
      _userRole = role;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_userRole == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    switch (_userRole) {
      case 'student':
        return _buildStudentNavigation();
      case 'instructor':
        return _buildInstructorNavigation();
      case 'admin':
        return _buildAdminNavigation();
      default:
        return _buildStudentNavigation(); // Fallback
    }
  }

  Widget _buildStudentNavigation() {
    final List<Widget> _pages = [
      const StudentHomeScreen(),
      const CoursesScreen(),
      const QuizListScreen(),
      const StudentProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _buildBottomNavigationBar([
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.book_outlined),
          activeIcon: Icon(Icons.book),
          label: 'Courses',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.quiz_outlined),
          activeIcon: Icon(Icons.quiz),
          label: 'Quiz',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ]),
    );
  }

  Widget _buildInstructorNavigation() {
    final List<Widget> _pages = [
      const InstructorHomeScreen(),
      const CoursesScreen(),
      const InstructorCoursesScreen(),
      const InstructorStudentsScreen(),
      const QuizListScreen(),
      const InstructorProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _buildBottomNavigationBar([
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.search_rounded),
          activeIcon: Icon(Icons.search_rounded),
          label: 'Explore',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.add_circle_outline),
          activeIcon: Icon(Icons.add_circle),
          label: 'New',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.people_outline),
          activeIcon: Icon(Icons.people),
          label: 'Students',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.quiz_outlined),
          activeIcon: Icon(Icons.quiz),
          label: 'Quiz',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ]),
    );
  }

  Widget _buildAdminNavigation() {
    final List<Widget> _pages = [
      const AdminDashboardScreen(),
      const AdminUsersScreen(),
      const AdminCoursesScreen(),
      const QuizListScreen(),
      const InstructorRequestsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _buildBottomNavigationBar([
        const BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          activeIcon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.people_outline),
          activeIcon: Icon(Icons.people),
          label: 'Users',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.book_outlined),
          activeIcon: Icon(Icons.book),
          label: 'Courses',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.quiz_outlined),
          activeIcon: Icon(Icons.quiz),
          label: 'Quiz',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_add_outlined),
          activeIcon: Icon(Icons.person_add),
          label: 'Requests',
        ),
      ]),
    );
  }

  Widget _buildBottomNavigationBar(List<BottomNavigationBarItem> items) {
    const kIndigo600 = Color(0xFF4F46E5);
    const kSlate900 = Color(0xFF0F172A);
    const kSlate400 = Color(0xFF94A3B8);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: kSlate900.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: kIndigo600,
        unselectedItemColor: kSlate400,
        backgroundColor: Colors.white,
        elevation: 0,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        items: items,
      ),
    );
  }
}
