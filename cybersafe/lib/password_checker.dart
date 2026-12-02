
import 'package:flutter/material.dart';

class PasswordCheckerPage extends StatefulWidget {
  const PasswordCheckerPage({super.key});

@override
  State<PasswordCheckerPage> createState() =>
      _PasswordCheckerPageState();
}

class _PasswordCheckerPageState extends State<PasswordCheckerPage> {
  final TextEditingController passwordController =
      TextEditingController();

  bool hidePassword = true;

int get strength {
    final password = passwordController.text;
    int score = 0;

if (password.length >= 8) score++;
    if (password.length >= 12) score++;
    if (RegExp(r'[A-Z]').hasMatch(password)) score++;
    if (RegExp(r'[a-z]').hasMatch(password)) score++;
    if (RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(password)) score++;

return score;
  }

String get strengthText {
    if (passwordController.text.isEmpty) return 'Not checked';
    if (strength <= 2) return 'Weak';
    if (strength <= 4) return 'Medium';
    return 'Strong';
  }

Color get strengthColor {
    if (strengthText == 'Weak') return Colors.red;
    if (strengthText == 'Medium') return Colors.orange;
    if (strengthText == 'Strong') return Colors.greenAccent;
    return Colors.grey;
  }

@override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07111F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF07111F),
        foregroundColor: Colors.white,
        title: const Text('Password Checker'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.lock_outline,
              color: Color(0xFF168BFF),
              size: 55,
            ),
            const SizedBox(height: 20),
            const Text(
              'Check your password strength',
              style: TextStyle(
                color: Colors.white,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Enter a sample password to see how strong it is.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: passwordController,
              obscureText: hidePassword,
              style: const TextStyle(color: Colors.white),
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Enter a sample password',
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF10243A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    hidePassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Colors.blue,
                  ),
                  onPressed: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Password Strength',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: strength / 6,
              minHeight: 10,
              backgroundColor: Colors.white12,
              color: strengthColor,
            ),
            const SizedBox(height: 12),
            Text(
              strengthText,
              style: TextStyle(
                color: strengthColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Password tips',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _tip('Use at least 12 characters',
                passwordController.text.length >= 12),
            _tip('Include uppercase letters',
                RegExp(r'[A-Z]').hasMatch(passwordController.text)),
            _tip('Include lowercase letters',
                RegExp(r'[a-z]').hasMatch(passwordController.text)),
            _tip('Include numbers',
                RegExp(r'[0-9]').hasMatch(passwordController.text)),
            _tip('Include special characters',
                RegExp(r'[^A-Za-z0-9]').hasMatch(passwordController.text)),
            const SizedBox(height: 20),
            const Text(
              'Privacy: Your password is checked locally in this app. '
              'It is not sent to a server or saved by this feature. '
              'Use a sample password, not your real account password.',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

Widget _tip(String text, bool completed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(
            completed ? Icons.check_circle : Icons.circle_outlined,
            color: completed ? Colors.greenAccent : Colors.white54,
            size: 20,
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
