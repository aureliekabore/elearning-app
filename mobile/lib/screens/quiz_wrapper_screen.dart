import 'package:flutter/material.dart';
import 'quiz_screen.dart';
import 'quiz_list_screen.dart';

class QuizWrapperScreen extends StatelessWidget {
  const QuizWrapperScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Quiz'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF1F2937),
      ),
      body: const QuizListScreen(),
    );
  }
}
