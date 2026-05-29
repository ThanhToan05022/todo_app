import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todolist_app/page/auth/login_screen.dart';
import 'package:todolist_app/page/auth/register_screen.dart';

class Welcomescreen extends StatelessWidget {
  const Welcomescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 95),
                Text(
                  'Welcome to UpTodo',
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 32),
              ],
            ),
            const Text(
              'Please login to your account or create\n           new account to continue',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            const SizedBox(height: 370),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Get.to(() => Loginscreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff8687E7),
                ),
                child: const Text(
                  'LOGIN',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Get.to(() => const Registerscreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: const RoundedRectangleBorder(
                    side: BorderSide(color: Color(0xff8875FF)),
                  ),
                ),
                child: const Text(
                  'CREATE ACCOUNT',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
