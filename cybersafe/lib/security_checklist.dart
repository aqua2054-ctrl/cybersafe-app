
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SecurityChecklistPage extends StatefulWidget {
  const SecurityChecklistPage({super.key});

  @override
  State<SecurityChecklistPage> createState() =>
      _SecurityChecklistPageState();
}

class _SecurityChecklistPageState
    extends State<SecurityChecklistPage> {
  final List<String> checklistItems = [
    'Enable two-factor authentication (2FA)',
    'Use unique passwords for different accounts',
    'Update your operating system regularly',
    'Enable automatic security updates',
    'Avoid sensitive transactions on public Wi-Fi',
    'Review app permissions regularly',
  ];

  final Set<int> completedItems = {};
  @override
void initState() {
  super.initState();
  _loadCompletedItems();
}

Future<void> _loadCompletedItems() async {
  final prefs = await SharedPreferences.getInstance();
  final savedItems = prefs.getStringList('completedChecklistItems') ?? [];

  if (!mounted) return;

  setState(() {
    completedItems
      ..clear()
      ..addAll(savedItems.map((item) => int.tryParse(item))
          .whereType<int>());
  });
}

Future<void> _saveCompletedItems() async {
  final prefs = await SharedPreferences.getInstance();

  await prefs.setStringList(
    'completedChecklistItems',
    completedItems.map((item) => item.toString()).toList(),
  );
}

  @override
  Widget build(BuildContext context) {
    final int completed = completedItems.length;
    final int total = checklistItems.length;
    final double progress = completed / total;

    return Scaffold(
      backgroundColor: const Color(0xFF06111F),
      appBar: AppBar(
        title: const Text('Security Checklist'),
        backgroundColor: const Color(0xFF06111F),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.verified_user,
              color: Color(0xFF168BFF),
              size: 45,
            ),
            const SizedBox(height: 15),

            const Text(
              'Protect your digital life',
              style: TextStyle(
                color: Colors.white,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Complete these security practices to improve your online safety.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              '$completed of $total completed',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF168BFF),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Your Security Tasks',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                itemCount: checklistItems.length,
                itemBuilder: (context, index) {
                  final bool isCompleted =
                      completedItems.contains(index);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10243A),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isCompleted
                            ? const Color(0xFF168BFF)
                            : Colors.white24,
                      ),
                    ),
                    child: CheckboxListTile(
                      value: isCompleted,
                      activeColor: const Color(0xFF168BFF),
                      checkColor: Colors.white,
                      title: Text(
                        checklistItems[index],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          decoration: isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                   onChanged: (value) async {
  setState(() {
    if (value == true) {
      completedItems.add(index);
    } else {
      completedItems.remove(index);
    }
  });

  await _saveCompletedItems();
},
                    ),
                  );
                },
              ),
            ),

            if (completed == total)
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: Text(
                  'Excellent! You completed all security tasks!',
                  style: TextStyle(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
