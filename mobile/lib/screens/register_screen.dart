import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:ui';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/api_config.dart';
import '../utils/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _email = '';
  String _password = '';
  String _role = 'student';
  String _instructorName = '';
  bool _isLoading = false;
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (mounted) setState(() => _isLoading = true);
    
    try {
      final result = await AuthService.register(
        _name,
        _email,
        _password,
        _role,
        instructorName: _role == 'instructor' ? _instructorName : null,
      );
      
      if (result['success'] == true) {
        final user = result['user'];
        
        // Show appropriate message based on role
        String message;
        if (user['role'] == 'instructor' && user['status'] == 'pending') {
          message = 'Instructor request sent! Pending approval. You can use the app as a student while waiting.';
        } else {
          message = 'Registration successful!';
        }
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 4),
            ),
          );
        }
        
        // Navigate based on user role and status
        await Future.delayed(const Duration(seconds: 2));
        
        if (mounted) {
          if (user['role'] == 'admin') {
            Navigator.pushReplacementNamed(context, '/admin_dashboard');
          } else if (user['role'] == 'instructor') {
            // Even instructors go to student dashboard if pending
            Navigator.pushReplacementNamed(context, '/student_dashboard');
          } else {
            Navigator.pushReplacementNamed(context, '/student_dashboard');
          }
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result['error'] ?? 'Registration Error'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Connection Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message, style: const TextStyle(color: Colors.white)),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFF8FAFC), Color(0xFFF1F5F9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          
          // Decorative Blurred Circles
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF6366F1).withOpacity(0.12),
              ),
              child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80), child: Container(color: Colors.transparent)),
            ),
          ),

          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                       GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.black.withOpacity(0.05)),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                          ),
                          child: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E293B), size: 18),
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Create Account',
                        style: TextStyle(color: Color(0xFF1E293B), fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -1),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Sign up to get started on your learning path.',
                        style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.6), fontSize: 16),
                      ),
                      const SizedBox(height: 40),
                      
                      _buildTextField(
                        label: 'Full Name',
                        icon: Icons.person_outline_rounded,
                        onChanged: (v) => _name = v,
                        validator: (v) => v!.isEmpty ? 'Please enter your name' : null,
                      ),
                      const SizedBox(height: 18),
                      _buildTextField(
                        label: 'Email Address',
                        icon: Icons.email_outlined,
                        onChanged: (v) => _email = v,
                        validator: (v) => v!.isEmpty ? 'Please enter your email' : null,
                      ),
                      const SizedBox(height: 18),
                      _buildTextField(
                        label: 'Password',
                        icon: Icons.lock_outline_rounded,
                        isPassword: true,
                        onChanged: (v) => _password = v,
                        validator: (v) => v!.isEmpty ? 'Please enter your password' : null,
                      ),
                      const SizedBox(height: 18),
                      
                      _buildRoleSelector(),
                      
                      // Show instructor name field only when instructor is selected
                      if (_role == 'instructor') ...[
                        const SizedBox(height: 18),
                        _buildTextField(
                          label: 'Instructor Name',
                          icon: Icons.badge_outlined,
                          onChanged: (v) => _instructorName = v,
                          validator: (v) => _role == 'instructor' && v!.isEmpty 
                            ? 'Please enter your instructor name' 
                            : null,
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE3F2FD),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFF0052D4).withOpacity(0.2)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.info_outline, color: const Color(0xFF0052D4), size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Your request will be reviewed by an admin. You can use the app as a student while waiting for approval.',
                                  style: TextStyle(
                                    color: const Color(0xFF0052D4),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      
                      const SizedBox(height: 35),
                      _buildRegisterButton(),
                      
                      const SizedBox(height: 30),
                      Center(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/login'),
                          child: RichText(
                            text: TextSpan(
                              text: "Already have an account? ",
                              style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.5)),
                              children: const [
                                TextSpan(
                                  text: "Sign In",
                                  style: TextStyle(color: Color(0xFF6366F1), fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    bool isPassword = false,
    required Function(String) onChanged,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF1E293B), fontSize: 13, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black.withOpacity(0.05)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10)],
              ),
              child: TextFormField(
                obscureText: isPassword,
                style: const TextStyle(color: Color(0xFF1E293B), fontSize: 15),
                onChanged: onChanged,
                validator: validator,
                decoration: InputDecoration(
                  prefixIcon: Icon(icon, color: const Color(0xFF6366F1).withOpacity(0.7), size: 20),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  hintText: 'Enter your ${label.toLowerCase()}',
                  hintStyle: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.2), fontSize: 14),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Join as', style: TextStyle(color: Color(0xFF1E293B), fontSize: 13, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildRoleCard('Student', 'student', Icons.school_outlined)),
            const SizedBox(width: 12),
            Expanded(child: _buildRoleCard('Instructor', 'instructor', Icons.psychology_outlined)),
          ],
        ),
      ],
    );
  }

  Widget _buildRoleCard(String label, String value, IconData icon) {
    bool isSelected = _role == value;
    return GestureDetector(
      onTap: () => setState(() => _role = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6366F1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? const Color(0xFF6366F1) : Colors.black.withOpacity(0.05), width: 2),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.white : const Color(0xFF1E293B).withOpacity(0.2), size: 24),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF1E293B).withOpacity(0.4),
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRegisterButton() {
    return SizedBox(
      width: double.infinity,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFFA855F7)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6366F1).withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: _isLoading
              ? null
              : () {
                  if (_formKey.currentState!.validate()) {
                    _register();
                  }
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: _isLoading
              ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
              : const Text('Create Account', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
        ),
      ),
    );
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24), side: const BorderSide(color: Colors.white10)),
          title: const Text('🎉 Registration Sent', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: Text(message, style: TextStyle(color: Colors.white.withOpacity(0.7))),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: const Text('Back to Login', style: TextStyle(color: Color(0xFF6366F1), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
