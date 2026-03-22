import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../utils/api_config.dart';
import '../utils/auth_service.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> with SingleTickerProviderStateMixin {
  List<dynamic> _users = [];
  List<dynamic> _courses = [];
  List<dynamic> _pendingRequests = [];
  bool _isLoading = true;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _loadAllData();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _loadAllData() async {
    try {
      final headers = await AuthService.getAuthHeaders();

      // Load Users
      final usersRes = await http.get(Uri.parse(ApiConfig.usersUrl), headers: headers);
      if (usersRes.statusCode == 200) _users = jsonDecode(usersRes.body);

      // Load Courses
      final coursesRes = await http.get(Uri.parse(ApiConfig.coursesUrl), headers: headers);
      if (coursesRes.statusCode == 200) _courses = jsonDecode(coursesRes.body);

      // Load Pending Instructors
      final pendingRes = await http.get(Uri.parse('${ApiConfig.baseUrl}/api/users/pending-instructors'), headers: headers);
      if (pendingRes.statusCode == 200) _pendingRequests = jsonDecode(pendingRes.body);

    } catch (e) {
      debugPrint('Error loading admin data: $e');
    }

    if (mounted) {
      if (_courses.isEmpty) _populateDemoCourses();
      if (_users.isEmpty) _populateDemoUsers();
      setState(() => _isLoading = false);
      _fadeController.forward();
    }
  }

  void _populateDemoUsers() {
    _users = [
      {'_id': 'demo_u1', 'name': 'Adama Traoré', 'role': 'instructor', 'email': 'adama@elearning.com'},
      {'_id': 'demo_u2', 'name': 'Awa Koné', 'role': 'student', 'email': 'awa@elearning.com'},
      {'_id': 'demo_u3', 'name': 'Sophie Martin', 'role': 'student', 'email': 'sophie@elearning.com'},
      {'_id': 'demo_u4', 'name': 'Marc Dubois', 'role': 'instructor', 'email': 'marc@expert.com'},
    ];
  }

  void _populateDemoCourses() {
    final imageIds = [
      'photo-1516321318423-f06f85e504b3', 'photo-1550745165-9bc0b252726f', 'photo-1581291518633-83b4ebd1d83e',
      'photo-1498050108023-c5249f4df085', 'photo-1460925895917-afdab827c52f', 'photo-1522202176988-66273c2fd55f',
      'photo-1517245386807-bb43f82c33c4', 'photo-1551434678-e076c223a692', 'photo-1531297484001-80022131f5a1',
      'photo-1526628953301-3e589a6a12ae', 'photo-1504384308090-c89eecbbabb8', 'photo-1552664730-d307ca884978',
      'photo-1515378791036-0648a3ef77b2', 'photo-1563986768609-322da13575f3', 'photo-1527689301367-7b1f3c348270',
      'photo-1529333166437-7750a6dd5a70', 'photo-1472289065668-ce650ac443d2', 'photo-1535350356005-fd52b3b524fb',
      'photo-1512486130939-2c4f79935e4f', 'photo-1542744173-8e7e53415bb0',
    ];
    _courses = List.generate(20, (i) {
      final categories = ['Développement', 'Design', 'Business', 'Marketing', 'Data Science'];
      final cat = categories[i % categories.length];
      return {
        '_id': 'demo_$i',
        'title': [
          'Mastering Flutter & Dart', 'Modern UI/UX Design', 'Digital Marketing Essentials', 
          'Data Science with Python', 'Agile Project Management', 'Fullstack Web Development',
          'Cloud Architecture', 'Cybersecurity Fundamentals', 'Artificial Intelligence',
          'Blockchain Technology', 'Social Media Strategy', 'Professional Photography',
          'Financial Analysis', 'React.js Deep Dive', 'Machine Learning Basics',
          'Ethical Hacking', 'Public Speaking Masterclass', 'E-commerce Management',
          'iOS App Development', 'Graphic Design Principles'
        ][i],
        'category': cat,
        'image': 'https://images.unsplash.com/${imageIds[i]}?w=400&h=300&fit=crop&q=80',
      };
    });
  }

  Future<void> _deleteUser(String id) async {
    final confirmed = await _showConfirmDialog('Delete User', 'Are you sure you want to permanently delete this user account?');
    if (!confirmed) return;

    if (id.startsWith('demo_')) {
      setState(() => _users.removeWhere((u) => u['_id'] == id));
      _showSnackBar('Demo user removed from view', Colors.green);
      return;
    }

    try {
      final headers = await AuthService.getAuthHeaders();
      final res = await http.delete(Uri.parse('${ApiConfig.usersUrl}/$id'), headers: headers);
      if (res.statusCode == 200) {
        _showSnackBar('User deleted successfully', Colors.green);
        _loadAllData();
      }
    } catch (e) { _showSnackBar('Error deleting user', Colors.red); }
  }

  Future<void> _deleteCourse(String id) async {
    final confirmed = await _showConfirmDialog('Delete Course', 'Are you sure you want to delete this course and all its content?');
    if (!confirmed) return;

    if (id.startsWith('demo_')) {
      setState(() => _courses.removeWhere((c) => c['_id'] == id));
      _showSnackBar('Demo course removed from view', Colors.green);
      return;
    }

    try {
      final headers = await AuthService.getAuthHeaders();
      final res = await http.delete(Uri.parse('${ApiConfig.coursesUrl}/$id'), headers: headers);
      if (res.statusCode == 200) {
        _showSnackBar('Course successfully deleted', Colors.green);
        _loadAllData();
      }
    } catch (e) { _showSnackBar('Error during deletion', Colors.red); }
  }

  Future<void> _approveReq(String id) async {
    try {
      final headers = await AuthService.getAuthHeaders();
      final res = await http.post(Uri.parse(ApiConfig.approveInstructorUrl(id)), headers: headers);
      if (res.statusCode == 200) {
        _showSnackBar('Instructor approved!', Colors.green);
        _loadAllData();
      }
    } catch (e) { _showSnackBar('Error during approval', Colors.red); }
  }

  Future<void> _rejectReq(String id) async {
    try {
      final headers = await AuthService.getAuthHeaders();
      final res = await http.post(Uri.parse(ApiConfig.rejectInstructorUrl(id)), headers: headers);
      if (res.statusCode == 200) {
        _showSnackBar('Request rejected', Colors.orange);
        _loadAllData();
      }
    } catch (e) { _showSnackBar('Error during rejection', Colors.red); }
  }

  Future<bool> _showConfirmDialog(String t, String m) async {
    return await showDialog(
      context: context,
      builder: (c) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(t, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold)),
        content: Text(m, style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.7))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text('Cancel', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.5)))),
          TextButton(
            onPressed: () => Navigator.pop(c, true), 
            child: const Text('Delete', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold))
          ),
        ],
      )
    ) ?? false;
  }

  void _showSnackBar(String m, Color c) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m), backgroundColor: c, behavior: SnackBarBehavior.floating));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: Stack(
        children: [
          _buildBgDecor(),
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(
                    child: _isLoading 
                      ? const Center(child: CircularProgressIndicator(color: Color(0xFF00BCD4)))
                      : RefreshIndicator(
                          onRefresh: _loadAllData,
                          color: const Color(0xFF00BCD4),
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildStatCards(),
                                const SizedBox(height: 32),
                                
                                // Pending Requests Section
                                if (_pendingRequests.isNotEmpty) ...[
                                  _buildSectionHeader('Instructor Requests', Icons.person_add, const Color(0xFFF59E0B)),
                                  const SizedBox(height: 16),
                                  ..._pendingRequests.map((r) => _buildRequestCard(r)).toList(),
                                  const SizedBox(height: 32),
                                ],
                                
                                // Platform Users Section
                                _buildSectionHeader('Users', Icons.people, const Color(0xFF00BCD4)),
                                const SizedBox(height: 16),
                                if (_users.isEmpty)
                                  _buildEmptyState('No users found.', Icons.person_off)
                                else
                                  ..._users.map((u) => _buildUserManageCard(u)).toList(),
                                const SizedBox(height: 32),
                                
                                // Active Courses Section
                                _buildSectionHeader('Active Courses', Icons.book, const Color(0xFF10B981)),
                                const SizedBox(height: 16),
                                if (_courses.isEmpty)
                                  _buildEmptyState('No active courses.', Icons.book_outlined)
                                else
                                  ..._courses.map((c) => _buildCourseManageCard(c)).toList(),
                                const SizedBox(height: 100),
                              ],
                            ),
                          ),
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBgDecor() {
    return Positioned(
      top: -50, 
      left: -50, 
      child: Container(
        width: 300, 
        height: 300, 
        decoration: BoxDecoration(
          shape: BoxShape.circle, 
          color: const Color(0xFF00BCD4).withOpacity(0.08)
        ), 
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80), 
          child: Container(color: Colors.transparent)
        )
      )
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Admin Control', 
                  style: TextStyle(color: Color(0xFF1E293B), fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -0.5)
                )
              ),
              GestureDetector(
                onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black.withOpacity(0.05)),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                  ),
                  child: const Icon(Icons.logout_rounded, color: Color(0xFF1E293B), size: 18),
                ),
              ),
            ],
          ),
          Text(
            'System & Data Management',
            style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCards() {
    return Row(
      children: [
        Expanded(child: _buildModernStatCard('Users', _users.length.toString(), Icons.people, const Color(0xFF00BCD4))),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/courses'),
            child: _buildModernStatCard('Courses', _courses.length.toString(), Icons.book, const Color(0xFF10B981)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/instructor_requests'),
            child: _buildModernStatCard('Requests', _pendingRequests.length.toString(), Icons.pending_actions, const Color(0xFFF59E0B)),
          ),
        ),
      ],
    );
  }

  Widget _buildModernStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallStat(String l, String v, Color c, IconData? icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(20), 
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(v, style: TextStyle(color: c, fontSize: 24, fontWeight: FontWeight.w900)),
              if (icon != null) ...[
                const SizedBox(width: 8),
                Icon(icon, color: c, size: 20),
              ],
            ],
          ),
          Text(l.toUpperCase(), style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.3), fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18, top: 10),
      child: Text(t, style: const TextStyle(color: Color(0xFF1E293B), fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
    );
  }

  Widget _buildRequestCard(dynamic r) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFB923C).withOpacity(0.05), 
        borderRadius: BorderRadius.circular(20), 
        border: Border.all(color: const Color(0xFFFB923C).withOpacity(0.1))
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [
                Text(r['name'] ?? 'Applicant', style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w800, fontSize: 15)), 
                const SizedBox(height: 2),
                Text(r['email'] ?? '', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 11, fontWeight: FontWeight.w500))
              ]
            )
          ),
          Row(
            children: [
              ElevatedButton(
                onPressed: () => _approveReq(r['_id']), 
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981), 
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                ), 
                child: const Text('Approve', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => _rejectReq(r['_id']), 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent.withOpacity(0.1), 
                  foregroundColor: Colors.redAccent,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  side: BorderSide(color: Colors.redAccent.withOpacity(0.2))
                ), 
                child: const Text('Reject', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUserManageCard(dynamic u) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(18), 
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFF00BCD4).withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
            child: Text(u['name']?[0] ?? 'U', style: const TextStyle(color: Color(0xFF00BCD4), fontSize: 14, fontWeight: FontWeight.w900)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [
                Text(u['name'] ?? 'User', style: const TextStyle(color: Color(0xFF1E293B), fontSize: 14, fontWeight: FontWeight.w700)), 
                const SizedBox(height: 2),
                Text(u['role']?.toUpperCase() ?? 'STUDENT', style: TextStyle(color: const Color(0xFF00BCD4), fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.5))
              ]
            )
          ),
          IconButton(
            icon: Icon(Icons.delete_outline_rounded, color: const Color(0xFF1E293B).withOpacity(0.2), size: 20), 
            onPressed: () => _deleteUser(u['_id'])
          ),
        ],
      ),
    );
  }

  Widget _buildCourseManageCard(dynamic c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(20), 
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10)],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => Navigator.pushNamed(context, '/course_detail', arguments: c['_id']),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    c['image'] ?? 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=300',
                    width: 55,
                    height: 55,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 55, height: 55, color: const Color(0xFF00BCD4).withOpacity(0.05), 
                      child: const Icon(Icons.book_rounded, color: Color(0xFF00BCD4), size: 24)
                    ),
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c['title'] ?? 'Untitled Course', style: const TextStyle(color: Color(0xFF1E293B), fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: -0.2)),
                      Text(c['category']?.toUpperCase() ?? 'GENERAL', style: TextStyle(color: const Color(0xFF00BCD4), fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.delete_sweep_rounded, color: Colors.redAccent.withOpacity(0.3), size: 22), 
                  onPressed: () => _deleteCourse(c['_id'])
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              icon,
              size: 48,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            message,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
