import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/activity/activitas_screens.dart';
import 'package:quizz_app/features/class/class_screens.dart';
import 'package:quizz_app/features/homescreens/home_screens.dart';
import 'package:quizz_app/features/profile/profile_screens.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final dark = ChelperDictionary.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: Obx(
        () => SafeArea(
          child: SizedBox(
            height: 80,

            child: BottomNavigationBar(
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              currentIndex: controller.selectedIndex.value,
              selectedItemColor: Ccolors.primary,
              showUnselectedLabels: true,
              unselectedItemColor: Ccolors.grey,
              backgroundColor: dark ? Ccolors.black : Colors.white,
              selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),

              onTap: (index) => controller.selectedIndex.value = index,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home_filled),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.book_outlined),
                  activeIcon: Icon(Icons.book),
                  label: 'Kelas',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.access_time),
                  activeIcon: Icon(Icons.access_time_filled),
                  label: 'activitas',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_2_outlined),
                  activeIcon: Icon(Icons.person_2),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;
  final screens = [
    HomeScreens(),
    ClassScreens(),
    ActivitasScreens(),
    ProfileScreens(),
  ];
}
