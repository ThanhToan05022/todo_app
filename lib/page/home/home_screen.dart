import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todolist_app/compoment/add_task_bottom_sheet.dart';
import 'package:todolist_app/controller/home_controller.dart';
import 'package:todolist_app/page/home/calendar_screen.dart';
import 'package:todolist_app/page/home/focus_screen.dart';
import 'package:todolist_app/page/profile/profile_screen.dart';
import 'package:todolist_app/page/home/index_screen.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  final List<Widget> _screens = const [
    IndexScreen(),
    CalendarScreen(),
    FocusScreen(),
    ProfileScreen(),
  ];

  void _showAddTaskBottomSheet() {
    Get.bottomSheet(
      const AddTaskBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Obx(() => _screens[homeController.currentIndex.value]),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskBottomSheet,
        backgroundColor: const Color(0xFF8687E7),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          backgroundColor: const Color(0xFF363636),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white54,
          currentIndex: homeController.currentIndex.value,
          onTap: homeController.changeIndex,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Index',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined),
              label: 'Calendar',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.access_time_outlined),
              label: 'Focus',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
