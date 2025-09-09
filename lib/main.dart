import 'package:elssa_app/firebase_options.dart';
import 'package:elssa_app/presentation/auth/controller/auth_controller.dart';
import 'package:elssa_app/presentation/auth/signup_screen.dart';
import 'package:elssa_app/presentation/home/location_screen.dart';
import 'package:elssa_app/presentation/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Get.put(AuthController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ELSSA',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.deepPurple,
      ),
      home: const SplashScreen(),
      getPages: [
        GetPage(name: '/', page: () => const SplashScreen()),
        GetPage(name: '/login', page: () => SignUpScreen()),
        GetPage(name: '/location', page: () => const LocationScreen()),
      ],
    );
  }
}