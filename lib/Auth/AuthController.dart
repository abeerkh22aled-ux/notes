import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Screen/HomeScreen.dart';

class AuthController extends GetxController {
  static AuthController instance = Get.find();

  FirebaseAuth auth = FirebaseAuth.instance;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getDeviceToken();
  }

  void getDeviceToken() async {
    try {
      String? token = await FirebaseMessaging.instance.getToken();
      print("Device Token: $token");
    } catch (e) {
      print("Error fetching token: $e");
    }
  }

  void signUp(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("تنبيه", "يرجى ملء جميع الحقول", backgroundColor: Colors.orange);
      return;
    }
    try {
      isLoading.value = true;
      await auth.createUserWithEmailAndPassword(
          email: email.trim(),
          password: password.trim()
      );
      Get.offAll(() => const HomeScreen());
      Get.snackbar("نجاح", "تم إنشاء الحساب بنجاح",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("خطأ", "فشل إنشاء الحساب: ${e.toString()}",
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  void login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("تنبيه", "يرجى ملء جميع الحقول", backgroundColor: Colors.orange);
      return;
    }
    try {
      isLoading.value = true;
      await auth.signInWithEmailAndPassword(
          email: email.trim(),
          password: password.trim()
      );
      Get.offAll(() => const HomeScreen());
    } catch (e) {
      Get.snackbar("خطأ في تسجيل الدخول", "البيانات غير صحيحة",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    try {
      await auth.signOut();
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar("خطأ", "فشل تسجيل الخروج: $e");
    }
  }
}