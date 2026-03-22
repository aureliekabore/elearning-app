import 'package:flutter/material.dart';
import 'course_player_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:ui';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/api_config.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseId;

  const CourseDetailScreen({super.key, required this.courseId});

  @override
  _CourseDetailScreenState createState() => _CourseDetailScreenState();
}
class _CourseDetailScreenState extends State<CourseDetailScreen> with TickerProviderStateMixin {
  String? _token;
  Map<dynamic, dynamic>? _course;
  double _userRating = 0;
  late TabController _tabController;
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _loadToken();
    _fetchCourse();
    _controller.forward();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() => _token = prefs.getString('token'));
  }

  Future<void> _fetchCourse() async {
    if (widget.courseId.startsWith('demo_')) {
      if (mounted) setState(() => _course = _getDefaultCourse(widget.courseId));
      return;
    }

    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.coursesUrl}/${widget.courseId}'),
        headers: {'Authorization': 'Bearer ${_token ?? ''}'},
      ).timeout(const Duration(seconds: 5));
      
      if (response.statusCode == 200) {
        final dynamic data = jsonDecode(response.body);
        if (data is Map && mounted) {
          setState(() => _course = data);
          return;
        }
      }
    } catch (_) {}

    if (mounted) setState(() => _course = _getDefaultCourse(widget.courseId));
  }

  Map<dynamic, dynamic> _getDefaultCourse(String id) {
    final imageIds = [
      'photo-1516321318423-f06f85e504b3', 'photo-1550745165-9bc0b252726f', 'photo-1581291518633-83b4ebd1d83e',
      'photo-1498050108023-c5249f4df085', 'photo-1460925895917-afdab827c52f', 'photo-1522202176988-66273c2fd55f',
      'photo-1517245386807-bb43f82c33c4', 'photo-1551434678-e076c223a692', 'photo-1531297484001-80022131f5a1',
      'photo-1526628953301-3e589a6a12ae', 'photo-1504384308090-c89eecbbabb8', 'photo-1552664730-d307ca884978',
    ];
    final titles = [
      'Mastering Flutter & Dart', 'Modern UI/UX Design', 'Digital Marketing Essentials', 
      'Data Science with Python', 'Agile Project Management', 'Fullstack Web Development',
      'Cloud Architecture', 'Cybersecurity Fundamentals', 'Artificial Intelligence',
      'Blockchain Technology', 'Social Media Strategy', 'Professional Photography',
    ];
    
    int index = 0;
    if (id.isEmpty) { index = 0; }
    else if (id.contains('_')) { index = int.tryParse(id.split('_').last) ?? 0; }
    else { index = int.tryParse(id) ?? 0; }
    if (index < 0 || index >= titles.length) index = 0;

    return {
      '_id': id.isEmpty ? 'demo_0' : id,
      'title': titles[index],
      'description': "This intensive course is designed to transform your theoretical skills into practical expertise immediately exploitable in the job market. \n\nYou will learn not only fundamental concepts, but also industry best practices, advanced design patterns, and production deployment strategies. \n\nIncluded: Real-world projects, mentoring sessions, and lifetime access to updated resources.",
      'instructor': {'name': 'Expert EduPortal Team'},
      'category': 'Professional Training',
      'image': 'https://images.unsplash.com/${imageIds[index]}?w=800&h=500&fit=crop&q=80',
      'chapters': [
        {
          'title': 'Module 01: Foundations and Environment', 
          'duration': '2h 15min', 
          'content': 'In this first module, we lay the solid foundations necessary for your successful learning. Together we will configure your professional development environment.',
          'lessons': [
            {'title': 'Introduction to the curriculum and objectives', 'content': 'Detailed presentation of the path and targeted skills.'},
            {'title': 'Installation of cutting-edge tools', 'content': 'Configuration of VS Code, SDKs and simulators.'},
            {'title': 'System architecture', 'content': 'Understanding how components interact with each other.'},
          ]
        },
        {
          'title': 'Module 02: Advanced Development and Design', 
          'duration': '5h 45min', 
          'content': 'We move on to serious things. This module covers modern software architecture and UI/UX design principles applied to code.',
          'lessons': [
            {'title': 'Advanced Object-Oriented Programming', 'content': 'Master classes, inheritance and complex interfaces.'},
            {'title': 'SOLID Principles and Clean Code', 'content': 'How to write maintainable and scalable code.'},
            {'title': 'Modern Design Integration', 'content': 'Transforming Figma mockups into pixel-perfect interfaces.'},
          ]
        },
        {
          'title': 'Module 03: APIs, Backend and Security', 
          'duration': '4h 30min', 
          'content': 'Communicating with the outside world. Learn to connect your application to secure backend services and manage data flow.',
          'lessons': [
            {'title': 'Consuming RESTful APIs', 'content': 'Handling HTTP requests, Headers, and JWT authentication.'},
            {'title': 'Local data persistence', 'content': 'Using SQLite and SharedPreferences for offline mode.'},
            {'title': 'Securing exchanges', 'content': 'Data encryption and protection against common vulnerabilities.'},
          ]
        },
      ],
      'files': [
        {'originalName': 'Complete_Detailed_Syllabus.pdf', 'size': 2048 * 1024, 'mimeType': 'application/pdf'},
        {'originalName': 'Source_Code_Starter_Project.zip', 'size': 5120 * 1024, 'mimeType': 'application/zip'},
      ]
    };
  }

  Future<void> _enroll() async {
    if (_token == null) return;
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.coursesUrl}/${widget.courseId}/enroll'),
        headers: {'Authorization': 'Bearer $_token'},
      );
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enrolled successfully!')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enrollment failed. Please try again.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_course == null) {
      return const Scaffold(backgroundColor: Color(0xFFF8FAFC), body: Center(child: CircularProgressIndicator(color: Color(0xFF00BCD4))));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            _buildSliverAppBar(),
            SliverToBoxAdapter(
              child: Container(
                color: Colors.white,
                child: TabBar(
                  controller: _tabController,
                  indicatorColor: const Color(0xFF00BCD4),
                  labelColor: const Color(0xFF00BCD4),
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: 'Overview'),
                    Tab(text: 'Syllabus'),
                    Tab(text: 'Reviews'),
                  ],
                ),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildApercuTab(),
            _buildSyllabusTab(),
            _buildAvisTab(),
          ],
        ),
      ),
      bottomSheet: _buildBottomCTA(),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 300,
      backgroundColor: const Color(0xFF0F172A),
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              _course!['image'] ?? 'https://images.unsplash.com/photo-1542744173-8e7e53415bb0?w=600',
              fit: BoxFit.cover,
            ),
            Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color(0xFFF8FAFC).withOpacity(0.9), Colors.transparent], begin: Alignment.bottomCenter, end: Alignment.center))),
          ],
        ),
      ),
      leading: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: CircleAvatar(
          backgroundColor: Colors.black38,
          child: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18), onPressed: () => Navigator.pop(context)),
        ),
      ),
    );
  }

  Widget _buildTags() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: const Color(0xFF38BDF8).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: Text(_course!['category'] ?? 'General', style: const TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold, fontSize: 12)),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: Colors.black.withOpacity(0.03), borderRadius: BorderRadius.circular(8)),
          child: Text('Top Rated', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontWeight: FontWeight.bold, fontSize: 12)),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Text(
      _course!['title'] ?? 'Full Stack Development',
      style: const TextStyle(color: Color(0xFF1E293B), fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -1),
    );
  }

  Widget _buildInstructorInfo() {
    return Row(
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: const Color(0xFF00BCD4),
          child: Text((_course!['instructor']?['name']?.toString().substring(0, 1) ?? 'E').toUpperCase(), 
          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 10),
        Text('Taught by ', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 14)),
        Text(_course!['instructor']?['name'] ?? 'EduPortal Team', style: const TextStyle(color: Color(0xFF1E293B), fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildApercuTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTags(),
          const SizedBox(height: 16),
          _buildTitle(),
          const SizedBox(height: 16),
          _buildInstructorInfo(),
          const SizedBox(height: 24),
          _buildDescription(),
          const SizedBox(height: 30),
          _buildCourseStats(),
        ],
      ),
    );
  }

  Widget _buildCourseStats() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(Icons.access_time, '15.5h', 'Duration'),
          _buildStatItem(Icons.book_outlined, '32', 'Lessons'),
          _buildStatItem(Icons.language, 'EN', 'Language'),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF1976D2), size: 24),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildSyllabusTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCurriculum(),
          if (_course!['files'] != null && (_course!['files'] as List).isNotEmpty) ...[
            const SizedBox(height: 24),
            _buildFileList(),
          ],
        ],
      ),
    );
  }

  Widget _buildAvisTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))],
            ),
            child: Column(
              children: [
                const Text(
                  'Rate this course',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your feedback helps us improve the quality of our training.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: const Color(0xFF1E293B).withOpacity(0.5)),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return IconButton(
                      onPressed: () {
                        setState(() {
                          _userRating = index + 1.0;
                        });
                      },
                      icon: Icon(
                        index < _userRating ? Icons.star_rounded : Icons.star_outline_rounded,
                        color: index < _userRating ? Colors.amber : Colors.grey.shade400,
                        size: 40,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 16),
                if (_userRating > 0)
                  Text(
                    'You gave ${_userRating.toInt()} star${_userRating > 1 ? 's' : ''}',
                    style: const TextStyle(color: Color(0xFF00BCD4), fontWeight: FontWeight.bold),
                  ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _userRating == 0 ? null : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Thank you for your feedback!'), backgroundColor: Colors.green),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00BCD4),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: const Text('Submit my review', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          // Liste des avis réels ou mockés
          _buildReviewItem('Jean M.', 'Excellent course, very clear and well structured.', 5),
          _buildReviewItem('Marie L.', 'Very useful, the practical projects are great.', 4),
        ],
      ),
    );
  }

  Widget _buildReviewItem(String name, String comment, int rating) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Row(
                children: List.generate(5, (i) => Icon(i < rating ? Icons.star : Icons.star_border, size: 14, color: Colors.amber)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(comment, style: TextStyle(color: Colors.grey.shade600, fontSize: 13, height: 1.4)),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      _course!['description'] ?? '',
      style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.6), fontSize: 16, height: 1.6),
    );
  }

  Widget _buildCurriculum() {
    final chapters = (_course!['chapters'] as List?) ?? (_course!['lessons'] as List?) ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Course Curriculum', style: TextStyle(color: Color(0xFF1E293B), fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        ...chapters.asMap().entries.map((entry) {
          final i = entry.key;
          final ch = entry.value;
          return _buildCurriculumItem(i, ch);
        }).toList(),
      ],
    );
  }

  Widget _buildCurriculumItem(int index, dynamic ch) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: ListTile(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CoursePlayerScreen(courseId: widget.courseId)),
        ),
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 40,
          height: 40,
        decoration: BoxDecoration(color: const Color(0xFF00BCD4).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Center(child: Text('${index + 1}', style: const TextStyle(color: Color(0xFF00BCD4), fontWeight: FontWeight.bold))),
        ),
        title: Text(ch['title'] ?? 'Chapter', style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(ch['duration'] ?? '15 min read', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 12)),
        ),
        trailing: Icon(Icons.play_circle_fill_rounded, color: const Color(0xFF00BCD4).withOpacity(0.8)),
      ),
    );
  }

  Widget _buildFileList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Resource Files', style: TextStyle(color: Color(0xFF1E293B), fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        ...(_course!['files'] as List).map((f) => _buildFileItem(f)).toList(),
      ],
    );
  }

  Widget _buildFileItem(dynamic file) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.03), borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.file_present_rounded, color: Colors.black26),
        title: Text(file['originalName'] ?? 'Resource', style: const TextStyle(color: Color(0xFF1E293B), fontSize: 14)),
        trailing: const Icon(Icons.download_rounded, color: Colors.black12, size: 20),
        onTap: () {},
      ),
    );
  }

  Widget _buildBottomCTA() {
    return Container(
      height: 90,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.black.withOpacity(0.05))),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(colors: [Color(0xFF00BCD4), Color(0xFF1976D2)]),
          boxShadow: [BoxShadow(color: const Color(0xFF00BCD4).withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 5))],
        ),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CoursePlayerScreen(courseId: widget.courseId)),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: const Text(
            'Start Course',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
    );
  }
}
