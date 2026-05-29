import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todolist_app/compoment/my_textfield.dart';
import 'package:todolist_app/controller/auth_controller.dart';
import 'package:todolist_app/router/app_router.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final AuthController _authController = Get.find<AuthController>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCredentials();
  }

  void _loadCredentials() async {
    final creds = await _authController.getRememberedCredentials();
    if (creds['email']!.isNotEmpty) {
      usernameController.text = creds['email']!;
      passwordController.text = creds['password']!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              const SizedBox(height: 74),
              const Text(
                'Login',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 53),
              const Text(
                'Email',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Mytextfield(
                hintText: 'Enter your email',
                controller: usernameController,
              ),
              const SizedBox(height: 13),
              const Text(
                'Password',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Mytextfield(
                hintText: '••••••••••',
                controller: passwordController,
                isPassword: true,
              ),
              const SizedBox(height: 10),
              Obx(() => Row(
                children: [
                  Checkbox(
                    value: _authController.rememberMe.value,
                    onChanged: (val) {
                      _authController.rememberMe.value = val ?? false;
                    },
                    side: const BorderSide(color: Colors.white),
                    checkColor: Colors.white,
                    activeColor: const Color(0xff8687E7),
                  ),
                  const Text(
                    'Remember me',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              )),
              const SizedBox(height: 49),
              Obx(() => SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _authController.isLoading.value
                      ? null
                      : () {
                          _authController.login(
                            usernameController.text.trim(),
                            passwordController.text.trim(),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff8687E7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: _authController.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'Login',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                ),
              )),
              const SizedBox(height: 31),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'or',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 24),
              Obx(() => ElevatedButton(
                onPressed: _authController.isLoading.value
                    ? null
                    : () {
                        _authController.signInWithGoogle();
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(color: Color(0xff8875FF)),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/google.png', height: 24),
                    const SizedBox(width: 10),
                    const Text(
                      'Login with Google',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ],
                ),
              )),
              const SizedBox(height: 90),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      Get.toNamed(AppRoutes.register);
                    },
                    child: const Text.rich(
                      TextSpan(
                        text: 'Don\'t have an account? ',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xff979797),
                        ),
                        children: [
                          TextSpan(
                            text: ' Register',
                            style: TextStyle(fontSize: 12, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
