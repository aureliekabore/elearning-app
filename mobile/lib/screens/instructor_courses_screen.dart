import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:ui';
import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;
import '../utils/api_config.dart';
import '../utils/auth_service.dart';

class InstructorCoursesScreen extends StatefulWidget {
  const InstructorCoursesScreen({super.key});

  @override
  State<InstructorCoursesScreen> createState() => _InstructorCoursesScreenState();
}

class _InstructorCoursesScreenState extends State<InstructorCoursesScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _catController = TextEditingController();
  final _durationController = TextEditingController();
  XFile? _selectedImage;
  bool _isLoading = false;

  // Premium Colors
  static const kSlate900 = Color(0xFF0F172A);
  static const kIndigo600 = Color(0xFF4F46E5);
  static const kSlate50 = Color(0xFFF8FAFC);
  static const kSlate400 = Color(0xFF94A3B8);

  Future<void> _pickImage() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      
      if (pickedFile != null) {
        setState(() {
          _selectedImage = pickedFile;
        });
      }
    } catch (e) {
      _showError('Error picking image: $e');
    }
  }

  Future<void> _createCourse() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    
    try {
      final headers = await AuthService.getAuthHeaders();
      var request = http.MultipartRequest('POST', Uri.parse(ApiConfig.coursesUrl));
      request.headers.addAll(headers);

      request.fields['title'] = _titleController.text;
      request.fields['description'] = _descController.text;
      request.fields['category'] = _catController.text;
      request.fields['duration'] = _durationController.text;
      request.fields['price'] = '0'; // Free tier
      request.fields['chapters'] = jsonEncode([]);
      request.fields['status'] = 'published';

      if (_selectedImage != null) {
        if (kIsWeb) {
          final bytes = await _selectedImage!.readAsBytes();
          request.files.add(http.MultipartFile.fromBytes('image', bytes, filename: _selectedImage!.name));
        } else {
          request.files.add(await http.MultipartFile.fromPath('image', _selectedImage!.path));
        }
      }

      final response = await request.send();

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Course Published Successfully! 🎉'), backgroundColor: Colors.green));
          _titleController.clear();
          _descController.clear();
          _catController.clear();
          _durationController.clear();
          setState(() {
            _selectedImage = null;
          });
        }
      } else {
        final responseData = await response.stream.bytesToString();
        _showError('Failed to publish course: $responseData');
      }
    } catch (e) {
      _showError('Connection error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String m) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m), backgroundColor: Colors.redAccent));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSlate50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('New Course', style: TextStyle(color: kSlate900, fontWeight: FontWeight.w800, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImagePicker(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Create Excellence', style: TextStyle(color: kSlate900, fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -1)),
                    const SizedBox(height: 8),
                    Text('Design a curriculum that inspires the next generation.', style: TextStyle(color: kSlate400, fontSize: 14, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 48),
                    _buildModernField('Course Title', _titleController, 'e.g. Advanced Flutter Patterns', Icons.title_rounded),
                    const SizedBox(height: 24),
                    _buildModernField('Category', _catController, 'e.g. Software Engineering', Icons.category_rounded),
                    const SizedBox(height: 24),
                    _buildModernField('Description', _descController, 'What will your students achieve?', Icons.description_rounded, maxLines: 5),
                    const SizedBox(height: 24),
                    _buildModernField('Total Duration', _durationController, 'e.g. 10 hours', Icons.timer_rounded),
                    const SizedBox(height: 48),
                    _buildPublishButton(),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: double.infinity,
        height: 240,
        decoration: BoxDecoration(
          color: kSlate900,
          image: _selectedImage != null
              ? DecorationImage(
                  image: kIsWeb ? NetworkImage(_selectedImage!.path) : FileImage(File(_selectedImage!.path)) as ImageProvider,
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
                )
              : null,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_photo_alternate_rounded, color: Colors.white.withOpacity(0.8), size: 48),
              const SizedBox(height: 12),
              Text(
                'Add Course Thumbnail',
                style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernField(String label, TextEditingController controller, String hint, IconData icon, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: kSlate900, fontSize: 14, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: kSlate900.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: TextFormField(
            controller: controller,
            maxLines: maxLines,
            style: const TextStyle(color: kSlate900, fontWeight: FontWeight.w600),
            validator: (v) => (v == null || v.isEmpty) ? 'This field is required' : null,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: kIndigo600, size: 20),
              hintText: hint,
              hintStyle: TextStyle(color: kSlate400.withOpacity(0.5), fontSize: 14, fontWeight: FontWeight.w400),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: kSlate400.withOpacity(0.1))),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: kSlate400.withOpacity(0.1))),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: kIndigo600, width: 2)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPublishButton() {
    return SizedBox(
      width: double.infinity,
      child: GestureDetector(
        onTap: _isLoading ? null : _createCourse,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [kIndigo600, Color(0xFF6366F1)]),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: kIndigo600.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6))],
          ),
          child: Center(
            child: _isLoading 
              ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
              : const Text('Publish Course', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
          ),
        ),
      ),
    );
  }
}
