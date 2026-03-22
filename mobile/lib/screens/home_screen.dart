import 'package:flutter/material.dart';
import 'dart:ui';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Stack(
          children: [
            // Star-like background particles
            _buildBackground(),

            SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTopBar(context),
                          _buildHeroSection(context),
                          _buildStatsRow(),
                          _buildSectionHeader('🔥 Popular Categories', context),
                          _buildCategoriesRow(context),
                          _buildFeaturedSection(context),
                          _buildSectionHeader('✨ Why Choose Us', context),
                          _buildFeatureGrid(context),
                          _buildCTASection(context),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                  _buildBottomNav(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackground() {
    return Stack(
      children: [
        Container(color: const Color(0xFFF8FAFC)),
        Positioned(
          top: -100,
          right: -50,
          child: _blurCircle(500, const Color(0xFF6366F1).withOpacity(0.08)),
        ),
        Positioned(
          bottom: -100,
          left: -50,
          child: _blurCircle(500, const Color(0xFF38BDF8).withOpacity(0.06)),
        ),
        Positioned(
          top: 250,
          left: -100,
          child: _blurCircle(400, const Color(0xFFA855F7).withOpacity(0.05)),
        ),
        Positioned(
          bottom: 300,
          right: -150,
          child: _blurCircle(350, const Color(0xFFF472B6).withOpacity(0.04)),
        ),
      ],
    );
  }

  Widget _blurCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
        child: Container(color: Colors.transparent),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(colors: [Color(0xFF38BDF8), Color(0xFF6366F1)]),
            ),
            child: const CircleAvatar(
              radius: 22,
              backgroundColor: Color(0xFF1E293B),
              child: Icon(Icons.person_rounded, color: Colors.white70, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'EXPLORE THE FUTURE',
                  style: TextStyle(
                    color: const Color(0xFF6366F1).withOpacity(0.6),
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
                const Text(
                  'EduPortal',
                  style: TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1,
                  ),
                ),
              ],
            ),
          ),
          _premiumActionBtn(Icons.search_rounded, () => Navigator.pushNamed(context, '/courses')),
        ],
      ),
    );
  }

  Widget _premiumActionBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.03),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black.withOpacity(0.05)),
            ),
            child: Icon(icon, color: const Color(0xFF1E293B), size: 20),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF38BDF8).withOpacity(0.1),
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: const Color(0xFF38BDF8).withOpacity(0.3)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome, color: Color(0xFF38BDF8), size: 14),
                SizedBox(width: 8),
                Text(
                  'AI-POWERED LEARNING',
                  style: TextStyle(color: Color(0xFF38BDF8), fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          RichText(
            text: const TextSpan(
              style: TextStyle(color: Color(0xFF1E293B), fontSize: 36, fontWeight: FontWeight.w900, height: 1.1, letterSpacing: -1.5),
              children: [
                TextSpan(text: 'Shape Your\n'),
                TextSpan(text: 'Digital Future', style: TextStyle(color: Color(0xFF6366F1))),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildHeroCard(context),
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Stack(
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=800&q=80',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(color: Colors.white10, child: const Center(child: CircularProgressIndicator(color: Color(0xFF38BDF8), strokeWidth: 2)));
              },
              errorBuilder: (_, __, ___) => Container(color: Colors.white10, child: const Icon(Icons.image_not_supported_outlined, color: Colors.white24)),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.8), Colors.black.withOpacity(0.2)],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '2,500+ Masterclasses',
                    style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 0.5),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Learn from industry leaders\nand top experts worldwide.',
                    style: TextStyle(color: Colors.white, fontSize: 16, height: 1.4, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/courses'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF38BDF8),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: const Color(0xFF38BDF8).withOpacity(0.3), blurRadius: 10)],
                      ),
                      child: const Text('Start Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _premiumCTA({required String label, required VoidCallback onTap, required bool primary}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: primary ? const Color(0xFF6366F1) : Colors.black.withOpacity(0.03),
          borderRadius: BorderRadius.circular(16),
          boxShadow: primary ? [BoxShadow(color: const Color(0xFF6366F1).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))] : null,
          border: primary ? null : Border.all(color: Colors.black.withOpacity(0.05)),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: primary ? Colors.white : const Color(0xFF1E293B),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    final stats = [
      {'value': '10K+', 'label': 'Students'},
      {'value': '500+', 'label': 'Courses'},
      {'value': '95%', 'label': 'Trust'},
      {'value': '50+', 'label': 'Experts'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Row(
        children: stats.map((s) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _StatPill(value: s['value']!, label: s['label']!),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFeaturedSection(BuildContext context) {
    final featured = [
      {'title': 'UI/UX Masterclass', 'img': 'https://images.unsplash.com/photo-1586717791821-3f44a563de4c?w=400&q=80', 'cat': 'Design'},
      {'title': 'Fullstack Dev', 'img': 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=400&q=80', 'cat': 'Coding'},
      {'title': 'Digital Marketing', 'img': 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=400&q=80', 'cat': 'Business'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('⭐ Featured Courses', context),
        SizedBox(
          height: 180,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            scrollDirection: Axis.horizontal,
            itemCount: featured.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, i) {
              final c = featured[i];
              return GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/courses'),
                child: Container(
                  width: 240,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Stack(
                      children: [
                        Image.network(
                          c['img']!,
                          width: 240,
                          height: 180,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(color: Colors.white10, child: const Center(child: CircularProgressIndicator(color: Color(0xFF38BDF8), strokeWidth: 2)));
                          },
                          errorBuilder: (_, __, ___) => Container(color: Colors.white10, child: const Icon(Icons.image_not_supported_outlined, color: Colors.white24)),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(c['cat']!.toUpperCase(), style: const TextStyle(color: Color(0xFF6366F1), fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)),
                              const SizedBox(height: 4),
                              Text(c['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 35, 24, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Color(0xFF1E293B), fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: -0.5),
          ),
          Text(
            'See All',
            style: TextStyle(color: const Color(0xFF6366F1).withOpacity(0.8), fontSize: 13, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesRow(BuildContext context) {
    final cats = [
      {'label': 'Code', 'icon': Icons.code_rounded, 'color': const Color(0xFF38BDF8), 'route': '/courses', 'filter': 'Développement'},
      {'label': 'Quiz', 'icon': Icons.psychology_rounded, 'color': const Color(0xFF818CF8), 'route': '/quiz'},
      {'label': 'Biz', 'icon': Icons.trending_up_rounded, 'color': const Color(0xFF34D399), 'route': '/courses', 'filter': 'Business'},
      {'label': 'Social', 'icon': Icons.hub_rounded, 'color': const Color(0xFFF472B6), 'route': '/courses', 'filter': 'Marketing'},
      {'label': 'Data', 'icon': Icons.data_usage_rounded, 'color': const Color(0xFFFBBF24), 'route': '/courses', 'filter': 'Data Science'},
    ];

    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, i) {
          final cat = cats[i];
          final color = cat['color'] as Color;
          return GestureDetector(
            onTap: () => Navigator.pushNamed(
              context,
              cat['route'] as String,
              arguments: cat['filter'],
            ),
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: color.withOpacity(0.2)),
                  ),
                  child: Icon(cat['icon'] as IconData, color: color, size: 28),
                ),
                const SizedBox(height: 8),
                Text(
                  cat['label'] as String,
                  style: const TextStyle(color: Color(0xFF1E293B), fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeatureGrid(BuildContext context) {
    final features = [
      {
        'icon': Icons.rocket_launch_rounded,
        'title': 'Expert Path',
        'sub': 'Curated mastery tracks',
        'color': const Color(0xFF38BDF8),
        'route': '/expert-courses',
        'img': 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800&q=80'
      },
      {
        'icon': Icons.workspace_premium_rounded,
        'title': 'Certificates',
        'sub': 'Official proof of skill',
        'color': const Color(0xFFF472B6),
        'route': '/certified-degree',
        'img': 'https://images.unsplash.com/photo-1546410531-bb4caa6b424d?w=800&q=80'
      },
      {
        'icon': Icons.forum_rounded,
        'title': 'Live Mentor',
        'sub': '24/7 Expert Support',
        'color': const Color(0xFF34D399),
        'route': '/community-support',
        'img': 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=800&q=80'
      },
      {
        'icon': Icons.auto_graph_rounded,
        'title': 'Analytics',
        'sub': 'Track your growth',
        'color': const Color(0xFFFBBF24),
        'route': '/quality-education',
        'img': 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800&q=80'
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.1,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: features.length,
        itemBuilder: (context, i) {
          final f = features[i];
          final color = f['color'] as Color;
          return TweenAnimationBuilder<double>(
            duration: Duration(milliseconds: 600 + (i * 100)),
            tween: Tween(begin: 0.0, end: 1.0),
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 20 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, f['route'] as String),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8))],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    children: [
                      // Background Image
                      Image.network(
                        f['img'] as String,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(color: Colors.white10),
                      ),
                      // Dark Overlay for readability
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.black.withOpacity(0.85), Colors.black.withOpacity(0.4)],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                      // Glass border highlight
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: Colors.white.withOpacity(0.1), width: 1.5),
                        ),
                      ),
                      // Content
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle, border: Border.all(color: color.withOpacity(0.3), width: 1)),
                              child: Icon(f['icon'] as IconData, color: color, size: 20),
                            ),
                            const Spacer(),
                            Text(
                              f['title'] as String,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: -0.2),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              f['sub'] as String,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 11, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCTASection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 35, 24, 0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6366F1).withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const Icon(
                Icons.school_rounded,
                color: Colors.white,
                size: 48,
              ),
              const SizedBox(height: 16),
              const Text(
                'Start Learning Today',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Join 10,000+ students',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/register'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Text(
                            'Get Started',
                            style: TextStyle(
                              color: Color(0xFF6366F1),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.black.withOpacity(0.03)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem2(icon: Icons.grid_view_rounded, label: 'Explore', isActive: true, onTap: () {}),
                _NavItem2(icon: Icons.play_lesson_rounded, label: 'Course', onTap: () => Navigator.pushNamed(context, '/courses')),
                _NavItem2(icon: Icons.analytics_outlined, label: 'Dash', onTap: () => Navigator.pushNamed(context, '/dashboard')),
                _NavItem2(icon: Icons.person_2_rounded, label: 'User', onTap: () => Navigator.pushNamed(context, '/login')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String value;
  final String label;

  const _StatPill({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w900, fontSize: 18)),
          Text(label, style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  final String label;
  final bool outlined;
  final VoidCallback onTap;

  const _PillButton({required this.label, required this.outlined, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: outlined ? Colors.transparent : const Color(0xFF38BDF8),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: outlined ? Colors.white24 : Colors.transparent),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: outlined ? Colors.white70 : Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem2 extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem2({required this.icon, required this.label, this.isActive = false, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = isActive ? const Color(0xFF6366F1) : const Color(0xFF1E293B).withOpacity(0.3);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF6366F1).withOpacity(0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: isActive ? FontWeight.w900 : FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
