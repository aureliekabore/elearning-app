import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'dart:ui';
import '../utils/api_config.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with SingleTickerProviderStateMixin {
  String _role = '';
  int _stat1 = 0;
  int _stat2 = 0;
  int _stat3 = 0;
  int _stat4 = 0;
  List<dynamic> _users = [];
  List<dynamic> _pendingInstructors = [];
  bool _isLoading = false;
  Map<dynamic, dynamic>? _user;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _loadDashboardData();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _loadDashboardData() async {
    if (mounted) setState(() => _isLoading = true);
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token != null) {
      try {
        final decodedToken = JwtDecoder.decode(token);
        if (mounted) setState(() { _role = decodedToken['role'] ?? 'Admin'; _user = decodedToken; });

        final response = await http.get(Uri.parse(ApiConfig.usersUrl), headers: {'Authorization': 'Bearer $token'}).timeout(const Duration(seconds: 5));
        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          if (mounted) setState(() {
            _users = data is List ? data : [];
            _stat1 = _users.length;
            _stat2 = _users.where((u) => u['role'] == 'instructor').length;
            _stat3 = 12; // Demo live courses
          });
        }
        
        final pendingResponse = await http.get(Uri.parse('${ApiConfig.baseUrl}/api/users/pending-instructors'), headers: {'Authorization': 'Bearer $token'}).timeout(const Duration(seconds: 5));
        if (pendingResponse.statusCode == 200) {
          final pending = jsonDecode(pendingResponse.body);
          if (mounted) setState(() { _pendingInstructors = pending is List ? pending : []; _stat4 = _pendingInstructors.length; });
        }
      } catch (e) { _populateDemoData(); }
    } else { _populateDemoData(); }
    
    if (mounted) { setState(() => _isLoading = false); _fadeController.forward(); }
  }

  void _populateDemoData() {
    setState(() {
      _role = 'Admin';
      _user = {'name': 'Super Admin'};
      _stat1 = 1250; _stat2 = 48; _stat3 = 15; _stat4 = 3;
      _users = [
        {'name': 'Alice Smith', 'role': 'Student', 'email': 'alice@mail.com'},
        {'name': 'Bob Expert', 'role': 'Instructor', 'email': 'bob@mail.com'},
      ];
      _pendingInstructors = [
        {'_id': 'p1', 'name': 'John Doe', 'email': 'john@req.com'},
      ];
    });
  }

  Future<void> _approveInstructor(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final response = await http.post(Uri.parse('${ApiConfig.baseUrl}/api/users/approve-instructor/$id'), headers: {'Authorization': 'Bearer ${prefs.getString('token')}'});
    if (response.statusCode == 200) { _loadDashboardData(); }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Stack(
        children: [
          _buildBackgroundDecor(),
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: _loadDashboardData,
                      backgroundColor: const Color(0xFF1E293B),
                      color: const Color(0xFF38BDF8),
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
                        children: [
                          _buildStatGrid(),
                          const SizedBox(height: 40),
                          if (_pendingInstructors.isNotEmpty) ...[
                            _buildSectionHeader('Pending Requests', _stat4.toString()),
                            const SizedBox(height: 15),
                            ..._pendingInstructors.map((u) => _buildPendingCard(u)).toList(),
                            const SizedBox(height: 40),
                          ],
                          _buildSectionHeader('Recent Management', ''),
                          const SizedBox(height: 15),
                          _buildActionQuickLinks(),
                          const SizedBox(height: 40),
                          _buildSectionHeader('Platform Users', _users.length.toString()),
                          const SizedBox(height: 15),
                          ..._users.take(5).map((u) => _buildModernUserCard(u)).toList(),
                        ],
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

  Widget _buildBackgroundDecor() {
    return Positioned(
      top: -100,
      right: -50,
      child: Container(
        width: 300, height: 300,
        decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF38BDF8).withOpacity(0.05)),
        child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80), child: Container(color: Colors.transparent)),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFF38BDF8).withOpacity(0.3))),
            child: CircleAvatar(
              backgroundColor: const Color(0xFF38BDF8).withOpacity(0.1),
              child: Text(_user?['name']?.substring(0, 1) ?? 'A', style: const TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Admin Console', style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.w600)),
                Text(_user?['name'] ?? 'Administrator', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _buildCircleAction(Icons.logout_rounded, () async {
            final p = await SharedPreferences.getInstance(); await p.clear();
            Navigator.pushReplacementNamed(context, '/login');
          }),
        ],
      ),
    );
  }

  Widget _buildCircleAction(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), shape: BoxShape.circle, border: Border.all(color: Colors.white10)),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildStatGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildGlassStatCard('Students', _stat1.toString(), Icons.people_outline, const Color(0xFF38BDF8))),
            const SizedBox(width: 15),
            Expanded(child: _buildGlassStatCard('Instructors', _stat2.toString(), Icons.school_outlined, const Color(0xFF818CF8))),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(child: _buildGlassStatCard('Courses', _stat3.toString(), Icons.book_outlined, const Color(0xFFF472B6))),
            const SizedBox(width: 15),
            Expanded(child: _buildGlassStatCard('Awaiting', _stat4.toString(), Icons.pending_outlined, const Color(0xFFFB923C))),
          ],
        ),
      ],
    );
  }

  Widget _buildGlassStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 15),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          Text(label, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String count) {
    return Row(
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(width: 10),
        if (count.isNotEmpty) Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(color: const Color(0xFF38BDF8).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
          child: Text(count, style: const TextStyle(color: Color(0xFF38BDF8), fontSize: 10, fontWeight: FontWeight.bold)),
        ),
        const Spacer(),
        const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 14),
      ],
    );
  }

  Widget _buildPendingCard(dynamic u) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFFB923C).withOpacity(0.05), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFFB923C).withOpacity(0.2))),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: const Color(0xFFFB923C).withOpacity(0.1), child: const Icon(Icons.person_add_rounded, color: Color(0xFFFB923C), size: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(u['name'] ?? 'Candidate', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(u['email'] ?? '', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _approveInstructor(u['_id']),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(color: const Color(0xFFFB923C), borderRadius: BorderRadius.circular(12)),
              child: const Text('Approve', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionQuickLinks() {
    return Row(
      children: [
        Expanded(child: _buildSmallAction('Invite', Icons.mail_outline_rounded, const Color(0xFF38BDF8))),
        const SizedBox(width: 12),
        Expanded(child: _buildSmallAction('Log', Icons.history_rounded, Colors.white24)),
        const SizedBox(width: 12),
        Expanded(child: _buildSmallAction('Settings', Icons.tune_rounded, Colors.white24)),
      ],
    );
  }

  Widget _buildSmallAction(String l, IconData i, Color c) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white10)),
      child: Column(
        children: [
          Icon(i, color: c, size: 20),
          const SizedBox(height: 8),
          Text(l, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildModernUserCard(dynamic u) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.02), borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          CircleAvatar(radius: 18, backgroundColor: Colors.white10, child: Text(u['name']?[0] ?? 'U', style: const TextStyle(color: Colors.white38, fontSize: 12))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(u['name'] ?? 'User', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                Text(u['role']?.toUpperCase() ?? 'STUDENT', style: TextStyle(color: const Color(0xFF38BDF8), fontSize: 9, fontWeight: FontWeight.w800)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Colors.white10),
        ],
      ),
    );
  }
}
