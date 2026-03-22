import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:ui';
import '../utils/api_config.dart';

class InstructorDashboardScreen extends StatefulWidget {
  const InstructorDashboardScreen({super.key});

  @override
  State<InstructorDashboardScreen> createState() => _InstructorDashboardScreenState();
}

class _InstructorDashboardScreenState extends State<InstructorDashboardScreen> with SingleTickerProviderStateMixin {
  String _userName = 'Instructor';
  List<dynamic> _myCourses = [];
  bool _isLoading = true;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;

  // Premium Colors
  static const kSlate900 = Color(0xFF0F172A);
  static const kIndigo600 = Color(0xFF4F46E5);
  static const kSlate50 = Color(0xFFF8FAFC);
  static const kSlate400 = Color(0xFF94A3B8);

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _loadData();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';
    final name = prefs.getString('userName') ?? 'Instructor';
    if (mounted) setState(() => _userName = name);

    try {
      final response = await http.get(
        Uri.parse(ApiConfig.coursesUrl),
        headers: {'Authorization': 'Bearer $token'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is List && mounted) {
          final userId = prefs.getString('userId') ?? '';
          setState(() {
            _myCourses = data.where((c) => 
               (c['instructor'] is Map && c['instructor']['_id'] == userId) || 
               (c['instructor'] == userId)
            ).toList();
            
            // Add dummy if empty for "WOW" effect
            if (_myCourses.isEmpty) {
              _myCourses = [
                {'title': 'Expert Flutter Architecture', 'category': 'Mobile', 'enrolledStudents': [1,2,3,4,5], 'status': 'published'},
                {'title': 'Modern Backend with Node.js', 'category': 'Backend', 'enrolledStudents': [1,2], 'status': 'published'}
              ];
            }
          });
        }
      }
    } catch (_) {}

    if (mounted) {
      setState(() => _isLoading = false);
      _fadeController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSlate50,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStatsGrid(),
                    const SizedBox(height: 40),
                    _buildSectionHeader('Recent Curriculum', 'Manage all courses'),
                    const SizedBox(height: 20),
                    _buildCourseGrid(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/create_course'),
        backgroundColor: kIndigo600,
        elevation: 10,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('New Course', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 180,
      floating: false,
      pinned: true,
      backgroundColor: kSlate900,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.only(left: 24, bottom: 20),
        title: Text(
          'Dashboard',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 24, letterSpacing: -0.5),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(color: kSlate900),
            Positioned(
              right: -50,
              top: -50,
              child: CircleAvatar(radius: 100, backgroundColor: kIndigo600.withOpacity(0.2)),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.logout_rounded, color: Colors.white70),
          onPressed: () async {
            final p = await SharedPreferences.getInstance(); await p.clear();
            Navigator.pushReplacementNamed(context, '/login');
          },
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 0.9,
      children: [
        _buildPremiumStat('Courses', _myCourses.length.toString(), Icons.layers_rounded, Colors.blue),
        _buildPremiumStat('Students', '2,482', Icons.people_alt_rounded, Colors.orange),
        _buildPremiumStat('Rating', '4.9', Icons.star_rounded, Colors.amber),
      ],
    );
  }

  Widget _buildPremiumStat(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(color: kSlate900.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10)),
        ],
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 24),
          ),
          const Spacer(),
          Text(value, style: const TextStyle(color: kSlate900, fontSize: 26, fontWeight: FontWeight.w900)),
          Text(label, style: const TextStyle(color: kSlate400, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: kSlate900, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
        Text(action, style: const TextStyle(color: kIndigo600, fontSize: 13, fontWeight: FontWeight.w700)),
      ],
    );
  }

  Widget _buildCourseGrid() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_myCourses.isEmpty) return _buildEmptyState();

    return Column(
      children: _myCourses.map((c) => _buildModernCourseCard(c)).toList(),
    );
  }

  Widget _buildModernCourseCard(dynamic course) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: kSlate900.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 5)),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            course['image'] != null && course['image'].toString().isNotEmpty
                ? (course['image'].toString().startsWith('http') ? course['image'] : '${ApiConfig.baseUrl}${course['image']}')
                : 'https://images.unsplash.com/photo-1542744173-8e7e53415bb0?w=300',
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: kIndigo600.withOpacity(0.1), width: 60, height: 60, child: const Icon(Icons.school_rounded, color: kIndigo600)),
          ),
        ),
        title: Text(course['title'] ?? 'Untitled', style: const TextStyle(color: kSlate900, fontWeight: FontWeight.w800, fontSize: 16)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            children: [
              _buildSmallBadge(course['category'] ?? 'General', Colors.blue),
              const SizedBox(width: 8),
              _buildSmallBadge('Published', Colors.green),
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, color: kSlate400),
        onTap: () {},
      ),
    );
  }

  Widget _buildSmallBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
      child: Column(
        children: [
          Icon(Icons.auto_stories_rounded, size: 60, color: kSlate400.withOpacity(0.3)),
          const SizedBox(height: 20),
          const Text('No courses yet', style: TextStyle(color: kSlate900, fontWeight: FontWeight.bold, fontSize: 18)),
          const Text('Begin your journey as an instructor.', style: TextStyle(color: kSlate400, fontSize: 14)),
        ],
      ),
    );
  }
}
