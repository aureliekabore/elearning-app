import 'package:flutter/material.dart';

class SpecificationsScreen extends StatelessWidget {
  const SpecificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Course Specs', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(color: const Color(0xFF38BDF8).withOpacity(0.05), shape: BoxShape.circle),
              child: const Icon(Icons.description_outlined, color: Color(0xFF38BDF8), size: 60),
            ),
            const SizedBox(height: 30),
            const Text('Technical Details', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('Advanced specifications for our modules.\nEverything you need to know, coming soon.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withOpacity(0.4), height: 1.5)),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(color: const Color(0xFF38BDF8).withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
              child: const Text('Download PDF Guide', style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
