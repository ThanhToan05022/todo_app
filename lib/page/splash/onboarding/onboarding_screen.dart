import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todolist_app/router/app_router.dart';

class OnboardingData {
  final String title;
  final String description;
  final String imagePath;
  OnboardingData({
    required this.description,
    required this.imagePath,
    required this.title,
  });
}

class Onboardingscreen extends StatefulWidget {
  const Onboardingscreen({super.key});

  @override
  State<Onboardingscreen> createState() => _OnboardingscreenState();
}

class _OnboardingscreenState extends State<Onboardingscreen> {
  final PageController _pageController = PageController();
  int index = 0;
  final List<OnboardingData> _page = [
    OnboardingData(
      title: 'Manage your tasks',
      description:
          'You can easily manage all of your daily\n     tasks in DoMe for free.',
      imagePath: 'assets/images/onboarding1.png',
    ),
    OnboardingData(
      title: 'Create daily routine',
      description:
          'In Uptodo  you can create your\n   personalized routine to stay productive',
      imagePath: 'assets/images/onboarding2.png',
    ),
    OnboardingData(
      title: 'Organize your tasks',
      description:
          'You can organize your daily tasks by\n    adding your tasks into separate categories.',
      imagePath: 'assets/images/onboarding3.png',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {
                  Get.offAllNamed(AppRoutes.login);
                },
                child: Text(
                  'SKIP',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _page.length,
                onPageChanged: (pageIndex) {
                  setState(() {
                    index = pageIndex;
                  });
                },
                itemBuilder: (context, view) {
                  final item = _page[view];
                  return Column(
                    children: [
                      Image.asset(item.imagePath),
                      SizedBox(
                        height: 51.22,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _page.length,
                            (j) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 4,
                              width: j == index ? 24 : 16,
                              decoration: BoxDecoration(
                                color: j == index ? Colors.white : Colors.grey,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 105.22),
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 42),
                      Text(
                        textAlign: TextAlign.center,
                        item.description,
                        style: const TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      const SizedBox(height: 107),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 100),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(
                              'BACK',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.5),
                              ),
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff8875FF),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            onPressed: () {
                              if (index == _page.length - 1) {
                                Get.offAllNamed(AppRoutes.login);
                              } else {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 100),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                            child: const Text(
                              'NEXT',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
