import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/yojim_colors.dart';

class ProfileSetupScreen extends StatefulWidget {
  final VoidCallback onBack;
  final void Function(UserData data) onContinue;
  final UserData userData;

  const ProfileSetupScreen({
    super.key,
    required this.onBack,
    required this.onContinue,
    required this.userData,
  });

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _gender = <String>['Male', 'Female'];
  final _snapchatCtrl = TextEditingController();
  final _instagramCtrl = TextEditingController();
  String? _selectedGender;

  bool get _canContinue =>
      _selectedGender != null;

  void _submit() {
    widget.userData.gender = _selectedGender ?? '';
    widget.userData.snapchat = _snapchatCtrl.text.trim();
    widget.userData.instagram = _instagramCtrl.text.trim();
    widget.onContinue(widget.userData);
  }

  @override
  void dispose() {
    _snapchatCtrl.dispose();
    _instagramCtrl.dispose();
    super.dispose();
  }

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
                    onPressed: widget.onBack,
                    icon: const Icon(Icons.arrow_back, color: YojimColors.black),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Profile Setup',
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
                  _sectionTitle('Gender'),
                  const SizedBox(height: 8),
                  const Text(
                    'You\'ll be matched with people of the same gender by default',
                    style: TextStyle(fontSize: 12, color: YojimColors.gray),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _genderButton('Male')),
                      const SizedBox(width: 10),
                      Expanded(child: _genderButton('Female')),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _sectionTitle('Snapchat Username'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _snapchatCtrl,
                    onChanged: (_) => setState(() {}),
                    decoration: _inputDecoration('your_snapchat'),
                  ),
                  const SizedBox(height: 18),
                  _sectionTitle('Instagram Handle'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _instagramCtrl,
                    onChanged: (_) => setState(() {}),
                    decoration: _inputDecoration('@your_instagram'),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7ED),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFFBCB78)),
                    ),
                    child: const Text(
                      'Connect off-app: after matching, you\'ll connect with your gym partners through Snapchat and Instagram!',
                      style: TextStyle(fontSize: 13, color: YojimColors.black),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _canContinue ? _submit : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: YojimColors.orange,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: YojimColors.orange.withOpacity(0.5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                      child: const Text('Continue', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) => Text(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: YojimColors.black),
      );

  Widget _genderButton(String value) {
    final selected = _selectedGender == value;
    return SizedBox(
      height: 54,
      child: OutlinedButton(
        onPressed: () => setState(() => _selectedGender = value),
        style: OutlinedButton.styleFrom(
          backgroundColor: selected ? YojimColors.orange : Colors.white,
          foregroundColor: selected ? Colors.white : YojimColors.black,
          side: BorderSide(color: selected ? YojimColors.orange : const Color(0xFFE5E7EB), width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF9FAFB),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB), width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB), width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: YojimColors.orange, width: 2),
      ),
    );
  }
}
