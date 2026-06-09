import 'package:flutter/material.dart';
import '../theme/yojim_colors.dart';

class SchoolPickerScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onSelectSchool;

  const SchoolPickerScreen({super.key, required this.onBack, required this.onSelectSchool});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: YojimColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  IconButton(
                    onPressed: onBack,
                    icon: const Icon(Icons.arrow_back, color: YojimColors.black),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Select Your School',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: YojimColors.black),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const Text(
                    'Choose your university to find gym partners on your campus',
                    style: TextStyle(color: YojimColors.gray, fontSize: 15),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: onSelectSchool,
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: YojimColors.orange, width: 2),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x14000000),
                            blurRadius: 18,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: const BoxDecoration(color: Color(0xFF990000), shape: BoxShape.circle),
                            child: const Center(
                              child: Text('USC', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'University of Southern California',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: YojimColors.black),
                                ),
                                SizedBox(height: 4),
                                Text('Los Angeles, CA', style: TextStyle(fontSize: 13, color: YojimColors.gray)),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: YojimColors.gray),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'More schools coming soon! 🎓',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: YojimColors.gray, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
