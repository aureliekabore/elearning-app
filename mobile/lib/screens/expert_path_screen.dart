import 'package:flutter/material.dart';
import 'dart:ui';

class ExpertPathScreen extends StatelessWidget {
  const ExpertPathScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Clean, light background
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  _buildSectionHeader('🚀 Career Mastery Tracks'),
                  const SizedBox(height: 16),
                  _buildTracksCarousel(context),
                  const SizedBox(height: 40),
                  _buildSectionHeader('🗺️ Your Path to Expert'),
                  const SizedBox(height: 16),
                  _buildRoadmap(context),
                  const SizedBox(height: 40),
                  _buildSectionHeader('🎓 Top Tier Mentors'),
                  const SizedBox(height: 16),
                  _buildMentorsList(context),
                  const SizedBox(height: 40),
                  _buildCTA(context),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 340,
      pinned: true,
      stretch: true,
      backgroundColor: const Color(0xFFF8FAFC),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E293B), size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground, StretchMode.blurBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=1200&q=80',
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    const Color(0xFFF8FAFC).withOpacity(1.0),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 40,
              left: 24,
              right: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF38BDF8).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF38BDF8).withOpacity(0.3)),
                    ),
                    child: const Text(
                      'ELITE PROGRAM',
                      style: TextStyle(color: Color(0xFF38BDF8), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'The Expert Path',
                    style: TextStyle(color: Color(0xFF1E293B), fontSize: 42, fontWeight: FontWeight.w900, letterSpacing: -1),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Intensive curriculums designed by industry leaders to take you from zero to elite.',
                    style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.6), fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(color: Color(0xFF1E293B), fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: -0.5),
    );
  }

  Widget _buildTracksCarousel(BuildContext context) {
    final tracks = [
      {'title': 'Fullstack Titan', 'img': 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=400', 'color': const Color(0xFF6366F1), 'cat': 'Développement'},
      {'title': 'AI Architect', 'img': 'https://images.unsplash.com/photo-1555255707-c079664889ec?w=400', 'color': const Color(0xFFF472B6), 'cat': 'Data Science'},
      {'title': 'UX Master', 'img': 'https://images.unsplash.com/photo-1586717791821-3f44a563de4c?w=400', 'color': const Color(0xFF34D399), 'cat': 'Design'},
    ];

    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: tracks.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, i) {
          final t = tracks[i];
          final color = t['color'] as Color;
          return GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/courses', arguments: t['cat']),
            child: Container(
              width: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
                image: DecorationImage(image: NetworkImage(t['img'] as String), fit: BoxFit.cover),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 32,
                      height: 4,
                      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
                    ),
                    const SizedBox(height: 8),
                    Text(t['title'] as String, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRoadmap(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          _buildRoadmapStep(context, '01', 'Core Foundations', 'Master the basics with 100+ labs.', true, '/feature_detail', {
            'title': 'Core Foundations',
            'description': 'Master the essential building blocks of your chosen track, from syntax to design patterns.',
            'icon': '📖'
          }),
          _buildRoadmapDivider(),
          _buildRoadmapStep(context, '02', 'Advanced Frameworks', 'Deep dive into performance & scale.', false, '/feature_detail', {
            'title': 'Advanced Frameworks',
            'description': 'Deep dive into performance, scalability, and industry-standard frameworks used by experts.',
            'icon': '⚡'
          }),
          _buildRoadmapDivider(),
          _buildRoadmapStep(context, '03', 'Real-world Capstone', 'Build and deploy a production system.', false, '/feature_detail', {
            'title': 'Real-world Capstone',
            'description': 'Build and deploy a complex, production-ready system to showcase your expertise.',
            'icon': '🚀'
          }),
          _buildRoadmapDivider(),
          _buildRoadmapStep(context, '04', 'Expert Certification', 'Get verified by our world-class panel.', false, '/certified-degree'),
        ],
      ),
    );
  }

  Widget _buildRoadmapStep(BuildContext context, String num, String title, String sub, bool active, String route, [Map<dynamic, dynamic>? args]) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route, arguments: args),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: active ? const Color(0xFF38BDF8) : const Color(0xFFF1F5F9),
              shape: BoxShape.circle,
              boxShadow: active ? [BoxShadow(color: const Color(0xFF38BDF8).withOpacity(0.3), blurRadius: 10)] : null,
            ),
            child: Center(child: Text(num, style: TextStyle(color: active ? Colors.white : const Color(0xFF94A3B8), fontWeight: FontWeight.bold))),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(sub, style: TextStyle(color: const Color(0xFF64748B), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoadmapDivider() {
    return Container(
      margin: const EdgeInsets.only(left: 23, top: 8, bottom: 8),
      height: 24,
      width: 2,
      color: const Color(0xFFF1F5F9),
    );
  }

  Widget _buildMentorsList(BuildContext context) {
    final mentors = [
      {'name': 'Sarah Drasner', 'role': 'Google Developer Expert', 'img': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200'},
      {'name': 'Kent C. Dodds', 'role': 'Trophy Expert', 'img': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200'},
      {'name': 'Angie Jones', 'role': 'Automation Leader', 'img': 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=200'},
    ];

    return Column(
      children: mentors.map((m) {
        return GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/instructor'),
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black.withOpacity(0.05)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Row(
              children: [
                CircleAvatar(radius: 24, backgroundImage: NetworkImage(m['img'] as String)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m['name'] as String, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(m['role'] as String, style: TextStyle(color: const Color(0xFF38BDF8), fontSize: 12, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Icon(Icons.verified_rounded, color: const Color(0xFF38BDF8).withOpacity(0.6), size: 20),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCTA(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF38BDF8), Color(0xFF6366F1)]),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [BoxShadow(color: const Color(0xFF38BDF8).withOpacity(0.3), blurRadius: 25, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          const Text(
            'Ready to become an Expert?',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -1),
          ),
          const SizedBox(height: 12),
          const Text(
            'Join our elite community and accelerate your career with mentored experience.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/courses'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF1E293B),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: const Text('Enroll Now', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
