import 'package:flutter/material.dart';
import 'dart:ui';

class InstructorProfileScreen extends StatelessWidget {
  const InstructorProfileScreen({super.key});

  // Premium Colors
  static const kSlate900 = Color(0xFF0F172A);
  static const kIndigo600 = Color(0xFF4F46E5);
  static const kSlate50 = Color(0xFFF8FAFC);
  static const kSlate400 = Color(0xFF94A3B8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSlate50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Instructor Profile', style: TextStyle(color: kSlate900, fontWeight: FontWeight.w800, fontSize: 18)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: kSlate900, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 32),
            _buildProfileHeader(),
            const SizedBox(height: 40),
            _buildSection('Achievements', [
              _buildModernTile('Senior Educator', 'Top 5% Global Ranking', Icons.emoji_events_rounded, const Color(0xFFF59E0B)),
              _buildModernTile('Verified Expert', 'Credentials Validated', Icons.verified_rounded, kIndigo600),
            ]),
            const SizedBox(height: 32),
            _buildSection('Account Settings', [
              _buildModernTile('Personal Info', 'Name, Bio, Expertise', Icons.person_rounded, kSlate900),
              _buildModernTile('Notifications', 'Preferences & Alerts', Icons.notifications_active_rounded, kSlate900),
              _buildModernTile('Security', 'Password & 2FA Settings', Icons.security_rounded, kSlate900),
            ]),
            const SizedBox(height: 48),
            _buildSignOutButton(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: CircleAvatar(
                radius: 54,
                backgroundColor: kIndigo600.withOpacity(0.1),
                child: const Icon(Icons.person_rounded, size: 60, color: kIndigo600),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(color: kIndigo600, shape: BoxShape.circle),
              child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 14),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text('Alex Johnson', style: TextStyle(color: kSlate900, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(color: kIndigo600.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
          child: const Text('UI/UX Master Instructor', style: TextStyle(color: kIndigo600, fontSize: 13, fontWeight: FontWeight.w800)),
        ),
      ],
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: kSlate900, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
        const SizedBox(height: 16),
        ...items,
      ],
    );
  }

  Widget _buildModernTile(String t, String s, IconData i, Color c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: kSlate900.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: Icon(i, color: c, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t, style: const TextStyle(color: kSlate900, fontWeight: FontWeight.w800, fontSize: 15)),
                const SizedBox(height: 2),
                Text(s, style: TextStyle(color: kSlate400, fontSize: 12, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: kSlate400.withOpacity(0.5)),
        ],
      ),
    );
  }

  Widget _buildSignOutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: GestureDetector(
        onTap: () => Navigator.pushReplacementNamed(context, '/login'),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.redAccent.withOpacity(0.2)),
          ),
          child: const Center(
            child: Text('Sign Out Account', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w800, fontSize: 15)),
          ),
        ),
      ),
    );
  }
}
