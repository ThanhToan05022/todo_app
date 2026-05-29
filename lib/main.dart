import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:todolist_app/controller/home_controller.dart';
import 'package:todolist_app/router/app_router.dart';
import 'firebase_options.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todolist_app/model/todo_model.dart';
import 'package:todolist_app/model/user_model.dart';
import 'package:todolist_app/controller/auth_controller.dart';
import 'package:todolist_app/controller/todo_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TodoModelAdapter());
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(SubTaskAdapter());
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  Get.put(AuthController());
  Get.put(TodoController());
  Get.put(HomeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TodoList App',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF8687E7),
        scaffoldBackgroundColor: const Color(0xFF121212),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.splash,
      getPages: AppRoutes.routes,
    );
  }
}
