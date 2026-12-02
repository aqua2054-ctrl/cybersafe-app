
import 'package:flutter/material.dart';

class LearningCentrePage extends StatelessWidget {
  const LearningCentrePage({super.key});

  final List<Map<String, String>> lessons = const [
    {
      'title': 'What is Cybersecurity?',
      'description':
          'Cybersecurity is the practice of protecting computers, networks, applications and data from digital attacks.',
      'tip': 'Keep your devices and software updated.'
    },
    {
      'title': 'Understanding Phishing',
      'description':
          'Phishing is a cyberattack where criminals use fake emails, messages or websites to trick people into sharing sensitive information.',
      'tip': 'Check the sender and never click suspicious links.'
    },
    {
      'title': 'Password Security',
      'description':
          'Strong passwords help protect your online accounts. Use long, unique passwords for different accounts.',
      'tip': 'Use a password manager and enable two-factor authentication.'
    },
    {
      'title': 'What is Two-Factor Authentication?',
      'description':
          'Two-factor authentication (2FA) adds another verification step when you sign in, making accounts harder to access without permission.',
      'tip': 'Enable 2FA on important accounts whenever possible.'
    },
    {
      'title': 'Safe Internet Browsing',
      'description':
          'Safe browsing means being careful about websites, downloads, links and the information you share online.',
      'tip': 'Use trusted websites and avoid unknown downloads.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF06111F),
      appBar: AppBar(
        title: const Text('Learning Centre'),
        backgroundColor: const Color(0xFF06111F),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.school_outlined,
            color: Color(0xFF168BFF),
            size: 45,
          ),
          const SizedBox(height: 15),

          const Text(
            'Learn Cybersecurity',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Explore beginner-friendly lessons and improve your digital safety knowledge.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Available Lessons',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          ...lessons.map((lesson) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF10243A),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF168BFF),
                ),
              ),
              child: ExpansionTile(
                iconColor: const Color(0xFF168BFF),
                collapsedIconColor: Colors.white70,
                title: Text(
                  lesson['title']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                childrenPadding: const EdgeInsets.all(16),
                children: [
                  Text(
                    lesson['description']!,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF06111F),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Security Tip: ${lesson['tip']}',
                      style: const TextStyle(
                        color: Color(0xFF168BFF),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
