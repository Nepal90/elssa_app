import 'package:elssa_app/presentation/home/controller/home_controller.dart';
import 'package:elssa_app/presentation/home/home_screen.dart';
import 'package:elssa_app/presentation/home/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavigationScreen extends StatelessWidget {
  BottomNavigationScreen({super.key});

  final HomeController controller = Get.put(HomeController());

  final List<Widget> pages = [
    const HomeScreen(),
    const Center(child: Text("Rewards Screen")),
    const Center(child: Text("My Orders Screen")),
    const Center(child: Text("Bookings Screen")),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(

        body: pages[controller.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/home.png",
                height: 24,
                color: controller.currentIndex.value == 0
                    ? Colors.black
                    : Colors.grey,
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/reward.png",
                height: 24,
                color: controller.currentIndex.value == 1
                    ? Colors.black
                    : Colors.grey,
              ),
              label: "Rewards",
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/orders.png",
                height: 24,
                color: controller.currentIndex.value == 2
                    ? Colors.black
                    : Colors.grey,
              ),
              label: "My Orders",
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/bookings.png",
                height: 24,
                color: controller.currentIndex.value == 3
                    ? Colors.black
                    : Colors.grey,
              ),
              label: "Bookings",
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/profile.png",
                height: 24,
                color: controller.currentIndex.value == 4
                    ? Colors.black
                    : Colors.grey,
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
