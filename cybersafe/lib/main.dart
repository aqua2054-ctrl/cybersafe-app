
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'phishing_quiz.dart';
import 'security_checklist.dart';
import 'learning_centre.dart';
import 'password_checker.dart';
void main() {
  runApp(const CyberSafeApp());
}

class CyberSafeApp extends StatelessWidget {
  const CyberSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CyberSafe',
      theme: ThemeData.dark(),
      home: const CyberSafeHome(),
    );
  }
}

class CyberSafeHome extends StatefulWidget {
  const CyberSafeHome({super.key});

  @override
  State<CyberSafeHome> createState() => _CyberSafeHomeState();
}

class _CyberSafeHomeState extends State<CyberSafeHome> {
  int completedTasks = 0;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final savedItems =
        prefs.getStringList('completedChecklistItems') ?? [];

    if (!mounted) return;

    setState(() {
      completedTasks = savedItems.length.clamp(0, 6);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07111F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF07111F),
        title: const Text(
          'CyberSafe',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
  child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your digital safety starts here.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Learn how to protect yourself online.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF10243A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF168BFF),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.shield_outlined,
                    color: Color(0xFF168BFF),
                    size: 45,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Security Check',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Check your security habits and '
                    'discover ways to stay safe.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Explore CyberSafe',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            const CyberSafeFeature(
              icon: Icons.lock_outline,
              title: 'Password Checker',
              subtitle: 'Learn about stronger passwords',
            ),
            const CyberSafeFeature(
              icon: Icons.email_outlined,
              title: 'Phishing Awareness',
              subtitle: 'Learn to identify suspicious messages',
            ),
            const CyberSafeFeature(
              icon: Icons.checklist,
              title: 'Security Checklist',
              subtitle: 'Build safer online habits',
            ),
            
            
          const CyberSafeFeature(
  icon: Icons.school_outlined,
  title: 'Learning Centre',
  subtitle: 'Explore cybersecurity lessons',
      ), 
      // CyberSafeFeature
    ],
  ), // Column
), // SingleChildScrollView
), // Padding
); // Scaffold
}
}
class CyberSafeFeature extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const CyberSafeFeature({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
  borderRadius: BorderRadius.circular(14),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
       

builder: (context) {
if (title == 'Password Checker') {
  return const PasswordCheckerPage();
} else if (title == 'Phishing Awareness') {
    return const PhishingQuizPage();
  } else if (title.toLowerCase() == 'security checklist') {
    return const SecurityChecklistPage();
  } else if (title == 'Learning Centre') {
    return const LearningCentrePage();
  } else {
    return FeatureDetailPage(
      title: title,
      subtitle: subtitle,
    );
  }
},
),
);
},

  child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF10243A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF168BFF),
            size: 30,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ), // Container
); // InkWell
  }
}





class FeatureDetailPage extends StatefulWidget {
  final String title;
  final String subtitle;

  const FeatureDetailPage({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  State<FeatureDetailPage> createState() =>
      _FeatureDetailPageState();
}

class _FeatureDetailPageState extends State<FeatureDetailPage> {
  final TextEditingController _passwordController =
      TextEditingController();

  bool _obscurePassword = true;

  int get _score {
    final password = _passwordController.text;
    if (password.isEmpty) return 0;

    int score = 0;

    if (password.length >= 8) score++;
    if (password.length >= 12) score++;
    if (RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[a-z]').hasMatch(password)) {
      score++;
    }
    if (RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[^a-zA-Z0-9]').hasMatch(password)) score++;

    return score;
  }

  
String get _strength {
  if (_score <= 1) return 'Weak';
  if (_score <= 3) return 'Moderate';
  if (_score <= 4) return 'Strong';
  return 'Very Strong';
}


  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPasswordChecker = widget.title == 'Password Checker';

    return Scaffold(
      backgroundColor: const Color(0xFF06111F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF06111F),
        foregroundColor: Colors.white,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.subtitle,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF10243A),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFF168BFF),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.shield_outlined,
                    color: Color(0xFF168BFF),
                    size: 35,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Explore practical tips and learn how to improve your online safety.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            if (isPasswordChecker) ...[
              const SizedBox(height: 30),
              const Text(
                'Test your password strength',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                onChanged: (_) => setState(() {}),
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Enter a sample password',
                  hintStyle: const TextStyle(
                    color: Colors.white54,
                  ),
                  filled: true,
                  fillColor: const Color(0xFF10243A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  
suffixIcon: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(
        Icons.clear,
        color: Colors.white70,
      ),
      onPressed: () {
        _passwordController.clear();
        setState(() {});
      },
    ),
    IconButton(
      icon: Icon(
        _obscurePassword
            ? Icons.visibility
            : Icons.visibility_off,
        color: Colors.blue,
      ),
      onPressed: () {
        setState(() {
          _obscurePassword = !_obscurePassword;
        });
      },
    ),
  ],
),

                ),
              ),

              const SizedBox(height: 20),

              if (_passwordController.text.isNotEmpty) ...[
                Text(
                  'Password strength: $_strength',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: _score / 5,
                  minHeight: 9,
                  backgroundColor: Colors.white12,
                  
color: _score <= 1
    ? Colors.red
    : _score <= 3
        ? Colors.orange
        : _score <= 4
            ? Colors.lightBlue
            : Colors.green,

                ),
                const SizedBox(height: 20),
                const Text(
                  'Security suggestions',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                _tip('Use at least 8 characters',
                    _passwordController.text.length >= 8),
                _tip('Aim for 12 or more characters',
                    _passwordController.text.length >= 12),
                _tip('Mix uppercase and lowercase letters',
                    RegExp(r'[A-Z]').hasMatch(_passwordController.text) &&
                    RegExp(r'[a-z]').hasMatch(_passwordController.text)),
                _tip('Include numbers',
                    RegExp(r'[0-9]').hasMatch(_passwordController.text)),
                _tip('Include special characters',
                    RegExp(r'[^a-zA-Z0-9]').hasMatch(_passwordController.text)),
              ],

              const SizedBox(height: 15),
              const Text(
                'Privacy: This sample password is checked locally in the app. Do not enter a real password.',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _tip(String text, bool passed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(
            passed ? Icons.check_circle : Icons.cancel_outlined,
            color: passed ? Colors.green : Colors.orange,
            size: 19,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }
}
