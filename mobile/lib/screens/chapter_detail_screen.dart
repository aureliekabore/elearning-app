import 'package:flutter/material.dart';
import 'dart:ui';

class ChapterDetailScreen extends StatelessWidget {
  final String courseId;
  final int chapterIndex;
  final Map<dynamic, dynamic>? chapterData;

  const ChapterDetailScreen({
    super.key,
    required this.courseId,
    required this.chapterIndex,
    this.chapterData,
  });

  @override
  Widget build(BuildContext context) {
    final Map<dynamic, dynamic> data = chapterData ?? {};

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          _buildBackgroundDecor(),
          CustomScrollView(
            slivers: [
              _buildSliverAppBar(context, data),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoBar(data),
                      const SizedBox(height: 30),
                      if (data['videoUrl'] != null) _buildVideoPlayer(),
                      const SizedBox(height: 30),
                      if (data['content'] != null) _buildContent(data['content']),
                      const SizedBox(height: 40),
                      if (data['lessons'] != null && (data['lessons'] as List).isNotEmpty)
                        _buildLessonsSection(data['lessons']),
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundDecor() {
    return Positioned(
      bottom: -100,
      left: -50,
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF6366F1).withOpacity(0.05)),
        child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80), child: Container(color: Colors.transparent)),
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, Map data) {
    return SliverAppBar(
      backgroundColor: const Color(0xFF0F172A),
      elevation: 0,
      pinned: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E293B), size: 18),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        data['title'] ?? 'Chapter Detail',
        style: const TextStyle(color: Color(0xFF1E293B), fontSize: 18, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
    );
  }

  Widget _buildInfoBar(Map data) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(color: const Color(0xFF38BDF8).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: Row(
            children: [
              const Icon(Icons.timer_outlined, color: Color(0xFF38BDF8), size: 14),
              const SizedBox(width: 6),
              Text(data['duration'] ?? '15 min read', style: const TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
        ),
        const Spacer(),
        Text('Step ${chapterIndex + 1}', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.3), fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildVideoPlayer() {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.network(
              'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=600',
              fit: BoxFit.cover,
              opacity: const AlwaysStoppedAnimation(0.4),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF38BDF8)),
                child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 12),
              const Text('Play Lesson Video', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContent(String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Overview', style: TextStyle(color: Color(0xFF1E293B), fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Text(
          content,
          style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.7), fontSize: 16, height: 1.6),
        ),
      ],
    );
  }

  Widget _buildLessonsSection(List lessons) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Detailed Sections', style: TextStyle(color: Color(0xFF1E293B), fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        ...lessons.map((lesson) => _buildLessonItem(lesson)).toList(),
      ],
    );
  }

  Widget _buildLessonItem(dynamic lesson) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF38BDF8)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  lesson['title'] ?? 'Section',
                  style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ],
          ),
          if (lesson['content'] != null) ...[
            const SizedBox(height: 12),
            Text(
              lesson['content'],
              style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.5), fontSize: 14, height: 1.5),
            ),
          ],
        ],
      ),
    );
  }
}
