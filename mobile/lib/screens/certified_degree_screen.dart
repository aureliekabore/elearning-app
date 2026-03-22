import 'package:flutter/material.dart';

class CertifiedDegreeScreen extends StatelessWidget {
  const CertifiedDegreeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: const Color(0xFFF8FAFC),
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E293B), size: 18),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFFF472B6).withOpacity(0.2), Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: const Center(child: Icon(Icons.workspace_premium_rounded, color: Color(0xFFF472B6), size: 80)),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Your Certifications', style: TextStyle(color: Color(0xFF1E293B), fontSize: 32, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 12),
                  Text(
                    'Achieve your goals and earn verified degrees recognized by top industry leaders.',
                    style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.5), fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 40),
                  _buildCertTask('Course Completion', 'Earn a certificate for every course you finish.'),
                  _buildCertTask('Expert Certification', 'Pass advanced exams to get expert-level badges.'),
                  _buildCertTask('Degree Programs', 'Join 6-month intensive programs for full university credit.'),
                  const SizedBox(height: 50),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.black.withOpacity(0.05)),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.lock_clock_rounded, color: const Color(0xFF1E293B).withOpacity(0.1), size: 50),
                        const SizedBox(height: 20),
                        const Text('No Certificates Yet', style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 8),
                        Text('Start your first course to begin earning!', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 14)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertTask(String t, String s) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_outline_rounded, color: Color(0xFFF472B6), size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(s, style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
