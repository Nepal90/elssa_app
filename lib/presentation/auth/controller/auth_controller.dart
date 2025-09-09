import 'dart:ui';

import 'package:elssa_app/presentation/home/location_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:elssa_app/presentation/auth/login_screen.dart';

class AuthController extends GetxController {
  static AuthController get to => Get.find();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final Rxn<User> firebaseUser = Rxn<User>();

  @override
  void onInit() {
    super.onInit();

    firebaseUser.bindStream(_auth.authStateChanges());
  }

  //..................................Google Sign-In............... //
  
  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        print("Google sign-in canceled by user");
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        print("Login Successful: ${user.displayName}, ${user.email}");

        Get.snackbar(
          "Welcome 🎉",
          "Hello ${user.displayName ?? 'User'}! You are now logged in.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF323232),
          colorText: const Color(0xFFFFFFFF),
        );

        Get.offAll(() => const LocationScreen());
      } else {
        print("Login failed: user is null");
        Get.snackbar("Error", "Google login failed",
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      print("Google sign-in error: $e");
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  //.........................Sign Out............................//

  Future<void> signOut() async {
    await _auth.signOut();
    await GoogleSignIn().signOut();

    Get.snackbar(
      "Logged Out",
      "You have been signed out successfully.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF323232),
      colorText: const Color(0xFFFFFFFF),
    );

    Get.offAll(() => const LoginScreen());
  }
}
