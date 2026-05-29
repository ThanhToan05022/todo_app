import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todolist_app/controller/auth_controller.dart';
import 'package:todolist_app/compoment/my_textfield.dart';
import 'package:todolist_app/page/settings/settings_screen.dart';
import 'package:todolist_app/compoment/profile_image.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthController _authController = Get.find<AuthController>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  File? _image;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _usernameController.text = _authController.auth.currentUser?.displayName ?? '';
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
      Get.snackbar('Image Selected', 'Local image selected.', 
        colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> _updateProfile() async {
    try {
      final user = _authController.auth.currentUser;
      if (user != null) {
        if (_usernameController.text.isNotEmpty) {
          await user.updateDisplayName(_usernameController.text);
        }
        if (_passwordController.text.isNotEmpty) {
          await user.updatePassword(_passwordController.text);
        }
        Get.snackbar('Success', 'Profile updated successfully', colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(), colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Profile', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () => Get.to(() => const SettingsScreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            ProfileImage(
              imageFile: _image,
              photoURL: _authController.auth.currentUser?.photoURL,
              onPickImage: _pickImage,
            ),
            const SizedBox(height: 32),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Username', style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
            const SizedBox(height: 8),
            Mytextfield(
              hintText: 'Enter username',
              controller: _usernameController,
            ),
            const SizedBox(height: 24),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Password', style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
            const SizedBox(height: 8),
            Mytextfield(
              hintText: 'Enter new password',
              controller: _passwordController,
              isPassword: true,
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _updateProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8687E7),
                ),
                child: const Text('Save Changes', style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => _authController.logout(),
              child: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
            ),
          ],
        ),
      ),
    );
  }
}
