import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/app_models.dart';
import '../theme/yojim_colors.dart';
import '../services/auth_service.dart';

class AccountCreationScreen extends StatefulWidget {
  final VoidCallback onBack;
  final void Function(UserData data) onContinue;

  const AccountCreationScreen({
    super.key,
    required this.onBack,
    required this.onContinue,
  });

  @override
  State<AccountCreationScreen> createState() => _AccountCreationScreenState();
}

class _AccountCreationScreenState extends State<AccountCreationScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  XFile? _pickedImage;

  bool get _isValidUscEmail =>
      _emailCtrl.text.trim().toLowerCase().endsWith('@usc.edu');

  bool get _canContinue =>
      _nameCtrl.text.trim().isNotEmpty &&
      _emailCtrl.text.trim().isNotEmpty &&
      _passwordCtrl.text.trim().isNotEmpty &&
      _isValidUscEmail;

  Future<void> _pickImage(ImageSource source) async {
    final image = await _picker.pickImage(source: source, imageQuality: 85);
    if (image != null) {
      setState(() {
        _pickedImage = image;
      });
    }
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Choose from gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: const Text('Take a photo'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _submit() async {
  if (!_isValidUscEmail) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Please use a USC email address.')),
    );
    return;
  }

  try {
    final authService = AuthService();

    await authService.signUp(
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text.trim(),
    );

    widget.onContinue(
      UserData(
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text.trim(),
        profileImagePath: _pickedImage?.path ?? '',
      ),
    );

  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Signup error: $e')),
    );
  }
}

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final imagePreview = _pickedImage == null
        ? Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_a_photo_outlined,
                    size: 34, color: YojimColors.gray),
                SizedBox(height: 8),
                Text(
                  'Add photo',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: YojimColors.gray,
                  ),
                ),
              ],
            ),
          )
        : ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.file(
              File(_pickedImage!.path),
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          );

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
                    'Create Account',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: YojimColors.black,
                    ),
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
                    'Profile Picture (optional)',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: YojimColors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: _showImagePickerOptions,
                    child: Center(child: imagePreview),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      _pickedImage == null ? 'Optional' : 'Photo selected',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _pickedImage == null ? Colors.grey : Colors.green,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  _label('Full Name'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameCtrl,
                    onChanged: (_) => setState(() {}),
                    decoration: _inputDecoration('Enter your full name'),
                  ),
                  const SizedBox(height: 18),
                  _label('Email'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _emailCtrl,
                    onChanged: (_) => setState(() {}),
                    keyboardType: TextInputType.emailAddress,
                    decoration: _inputDecoration('your.email@usc.edu'),
                  ),
                  const SizedBox(height: 18),
                  _label('Password'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _passwordCtrl,
                    onChanged: (_) => setState(() {}),
                    obscureText: true,
                    decoration: _inputDecoration('Create a password'),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7ED),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFFBCB78)),
                    ),
                    child: const Text(
                      'For this launch, accounts are restricted to USC email addresses.',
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
                        disabledBackgroundColor:
                            YojimColors.orange.withOpacity(0.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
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

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: YojimColors.black,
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