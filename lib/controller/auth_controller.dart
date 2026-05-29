import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:todolist_app/data/auth/firebase_auth.dart';
import 'package:todolist_app/page/home/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  static AuthController instance = Get.find();
  final AuthServices _authServices = AuthServices();

  late Rx<User?> _user;
  FirebaseAuth auth = FirebaseAuth.instance;

  RxBool isLoading = false.obs;
  RxBool rememberMe = false.obs;

  @override
  void onReady() {
    super.onReady();
    _user = Rx<User?>(auth.currentUser);
    _user.bindStream(auth.userChanges());
    ever(_user, _initialScreen);
  }

  void _initialScreen(User? user) {}

  Future<void> register(
    String email,
    String password,
    String confirmPassword,
  ) async {
    try {
      isLoading.value = true;
      final result = await _authServices.register(
        email,
        password,
        confirmPassword,
      );
      if (result != null) {
        Get.offAll(() => const Homescreen());
      } else {
        Get.snackbar(
          'Create account failed',
          'Unable to create account.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Create account failed',
        e is FirebaseAuthException
            ? e.message ?? 'Register failed.'
            : 'Register failed.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      final result = await _authServices.login(email, password);
      if (result != null) {
        if (rememberMe.value) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('email', email);
          await prefs.setString('password', password);
          await prefs.setBool('rememberMe', true);
        } else {
          final prefs = await SharedPreferences.getInstance();
          await prefs.remove('email');
          await prefs.remove('password');
          await prefs.setBool('rememberMe', false);
        }
        Get.offAll(() => const Homescreen());
      } else {
        Get.snackbar(
          'Login failed',
          'Please check your email and password.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        'Login failed',
        e.message ?? 'Login failed.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (_) {
      Get.snackbar(
        'Login failed',
        'Login failed.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<Map<String, String>> getRememberedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('email') ?? '';
    final password = prefs.getString('password') ?? '';
    rememberMe.value = prefs.getBool('rememberMe') ?? false;
    return {'email': email, 'password': password};
  }

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      final result = await _authServices.signInWithGoogle();
      if (result != null) {
        Get.offAll(() => const Homescreen());
      } else {
        Get.snackbar(
          'Login failed',
          'Google sign-in was canceled or failed.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        'Login failed',
        e.message ?? 'Google sign-in failed.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _authServices.signOut();
  }
}
