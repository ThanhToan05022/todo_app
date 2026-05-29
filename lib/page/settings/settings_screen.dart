import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todolist_app/compoment/settings_tile.dart';
import 'package:todolist_app/controller/auth_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: const Text('Settings', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        children: [
          const SizedBox(height: 16),
          _buildSectionTitle('Settings'),
          SettingsTile(
            icon: Icons.color_lens_outlined,
            title: 'Change app color',
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.text_format,
            title: 'Change app typography',
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.language,
            title: 'Change app language',
            onTap: () {},
          ),
          const SizedBox(height: 32),
          _buildSectionTitle('Import'),
          SettingsTile(
            icon: Icons.calendar_today_outlined,
            title: 'Import from Google Calendar',
            onTap: () {},
          ),
          const SizedBox(height: 32),
          _buildSectionTitle('Uptodo'),
          SettingsTile(
            icon: Icons.info_outline,
            title: 'About US',
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.help_outline,
            title: 'FAQ',
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.feedback_outlined,
            title: 'Help & Feedback',
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.thumb_up_outlined,
            title: 'Support US',
            onTap: () {},
          ),
          const SizedBox(height: 32),
          _buildSectionTitle('Account'),
          SettingsTile(
            icon: Icons.logout,
            iconColor: Colors.redAccent,
            title: 'Log out',
            textColor: Colors.redAccent,
            onTap: () {
              Get.find<AuthController>().logout();
            },
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFFAFAFAF),
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
