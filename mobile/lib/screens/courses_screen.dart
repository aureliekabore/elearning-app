import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:ui';
import '../utils/api_config.dart';

class CoursesScreen extends StatefulWidget {
  final String? initialCategory;
  const CoursesScreen({super.key, this.initialCategory});

  @override
  _CoursesScreenState createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> with SingleTickerProviderStateMixin {
  List<dynamic> _courses = [];
  final TextEditingController _searchController = TextEditingController();
  late String _selectedCategory;
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory ?? 'All';
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _populateDemoData();
    _fetchCourses();
    _controller.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Rafraîchir les cours quand on revient sur la page
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshCourses();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _controller.dispose();
    super.dispose();
  }

  List<String> _getCategories() {
    final categories = _courses
        .map((course) => course['category'] as String?)
        .where((c) => c != null)
        .cast<String>()
        .toSet()
        .toList();
    categories.insert(0, 'All');
    return categories;
  }

  List<dynamic> _getFilteredCourses() {
    return _courses.where((course) {
      final matchesSearch = _searchController.text.isEmpty ||
          (course['title']?.toString().toLowerCase() ?? '')
              .contains(_searchController.text.toLowerCase()) ||
          (course['description']?.toString().toLowerCase() ?? '')
              .contains(_searchController.text.toLowerCase());
              
      final matchesCategory = _selectedCategory == 'All' ||
          course['category'] == _selectedCategory;
          
      return matchesSearch && matchesCategory;
    }).toList()
      ..sort((a, b) {
        return (b['_id'] ?? '').toString().compareTo((a['_id'] ?? '').toString());
      });
  }

  void _populateDemoData() {
    final imageIds = [
      'photo-1516321318423-f06f85e504b3', 'photo-1550745165-9bc0b252726f', 'photo-1581291518633-83b4ebd1d83e',
      'photo-1498050108023-c5249f4df085', 'photo-1460925895917-afdab827c52f', 'photo-1522202176988-66273c2fd55f',
      'photo-1517245386807-bb43f82c33c4', 'photo-1551434678-e076c223a692', 'photo-1535350356005-fd52b3b524fb',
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
        'instructor': {'name': 'Expert EduPortal'},
        'category': cat,
        'lessons': List.filled(5 + (i % 5), {}),
        'image': 'https://images.unsplash.com/${imageIds[i]}?w=400&h=300&fit=crop&q=80',
      };
    });
  }

  Future<void> _fetchCourses() async {
    try {
      final response = await http.get(Uri.parse(ApiConfig.coursesUrl)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is List && data.isNotEmpty) {
          if (mounted) setState(() => _courses = data);
        }
      }
    } catch (_) {}
  }

  void _refreshCourses() {
    _fetchCourses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          _buildBackgroundAccent(),
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  _buildSearchBar(),
                  _buildCategoriesSection(),
                  Expanded(child: _buildCourseList()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundAccent() {
    return Positioned(
      top: -50,
      right: -50,
      child: Container(
        width: 250,
        height: 250,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF38BDF8).withOpacity(0.08),
        ),
        child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 70, sigmaY: 70), child: Container(color: Colors.transparent)),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Explore', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.5), fontSize: 14)),
          const Text(
            'Amazing Courses',
            style: TextStyle(color: Color(0xFF1E293B), fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.5),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.03),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black.withOpacity(0.05)),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() {}),
              style: const TextStyle(color: Color(0xFF1E293B)),
              decoration: InputDecoration(
                hintText: 'Search for courses...',
                hintStyle: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.3)),
                prefixIcon: Icon(Icons.search_rounded, color: const Color(0xFF1E293B).withOpacity(0.5)),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(icon: const Icon(Icons.close, color: Colors.black45, size: 20), onPressed: () => setState(() => _searchController.clear()))
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    final categories = _getCategories();
    return SizedBox(
      height: 50,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final cat = categories[i];
          final isSelected = _selectedCategory == cat;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF38BDF8) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.withOpacity(0.2)),
                boxShadow: isSelected ? [BoxShadow(color: const Color(0xFF38BDF8).withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))] : null,
              ),
              child: Center(
                child: Text(
                  cat,
                  style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF1E293B), fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, fontSize: 13),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCourseList() {
    final filtered = _getFilteredCourses();
    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off_rounded, color: Colors.white.withOpacity(0.1), size: 80),
            const SizedBox(height: 16),
            Text('No courses found', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 16)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: filtered.length,
      separatorBuilder: (_, __) => const SizedBox(height: 18),
      itemBuilder: (context, i) {
        final course = filtered[i];
        return _CourseCardPremium(course: course);
      },
    );
  }

  }

class _CourseCardPremium extends StatelessWidget {
  final dynamic course;
  const _CourseCardPremium({required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.03)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => Navigator.pushNamed(context, '/course_detail', arguments: course['_id']),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    course['image'] != null && course['image'].toString().isNotEmpty
                        ? (course['image'].toString().startsWith('http') ? course['image'] : '${ApiConfig.baseUrl}${course['image']}')
                        : 'https://images.unsplash.com/photo-1542744173-8e7e53415bb0?w=300',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: Colors.black12, width: 100, height: 100, child: Icon(Icons.image, color: Colors.black.withOpacity(0.1))),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(4, 16, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: const Color(0xFF38BDF8).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                        child: Text(course['category'] ?? 'General', style: const TextStyle(color: Color(0xFF38BDF8), fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        course['title'] ?? 'Untitled Course',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(Icons.person_rounded, size: 14, color: const Color(0xFF1E293B).withOpacity(0.4)),
                          const SizedBox(width: 4),
                          Text(course['instructor']?['name'] ?? 'Instructor', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 12)),
                          const Spacer(),
                          Icon(Icons.menu_book_rounded, size: 14, color: const Color(0xFF1E293B).withOpacity(0.4)),
                          const SizedBox(width: 4),
                          Text('${(course['lessons'] as List?)?.length ?? 0} lessons', style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
