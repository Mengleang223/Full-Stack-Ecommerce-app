import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:ecommerce_flutter/app/services/Storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/provider/api_provider.dart';
import '../routes/app_pages.dart';
import 'auth_controller.dart';

class AuthController extends GetxController {
  // Observable variables
  final _api = Get.find<APIprovider>();
  var isSignIn = true.obs;
  var isLoading = false.obs;
  var obscurePassword = true.obs;
  var obscureConfirmPassword = true.obs;

  // Form controllers
  final emailController = TextEditingController(text: "Mengleang168@gmail.com");
  final passwordController = TextEditingController(text: "123123123");
  final confirmPasswordController = TextEditingController();
  final nameController = TextEditingController();

  // Form keys
  final signInFormKey = GlobalKey<FormState>();
  final signUpFormKey = GlobalKey<FormState>();

  // Toggle between sign in and sign up
  void toggleAuthMode() {
    isSignIn.value = !isSignIn.value;
    clearControllers();
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  // Clear all controllers
  void clearControllers() {
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    nameController.clear();
  }

  // Sign In
  Future<void> signIn() async {
    if (signInFormKey.currentState!.validate()) {
      isLoading.value = true;

      try {
        final email = emailController.text.trim();
        final password = passwordController.text.trim();



        final response = await _api.signIn(email: email, password: password);
        if(response.statusCode != 200){
          throw Exception('Fail to sign in: ${response.data['message']}');
        }
        final data= response.data;
        StorageService.write(key: 'token', value: data['token']);
        StorageService.write(key: 'user', value: jsonEncode(data['user']));
        Get.offAllNamed(Routes.HOME);


      }on DioException {
        Get.snackbar(
          'Error',
          'Sign in failed. Please try again.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } catch (e) {
        Get.snackbar(
          'Error',

          e.toString(),
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } finally {
        isLoading.value = false;
      }
    }
  }

  // Sign Up
  Future<void> signUp() async {
    if (signUpFormKey.currentState!.validate()) {
      isLoading.value = true;

      try {
        final name = nameController.text;
        final email = emailController.text.trim();
        final password = passwordController.text.trim();

        final response = await _api.signUp(
          email: email,
          password: password,
          name: name,
        );

        if (response.statusCode != 200) {
          throw Exception('Fail to sign up: ${response.data['message']}');
        }
        // Add your sign up logic here
        Get.snackbar(
          'Success',
          'Account created successfully!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.defaultDialog(
          title: 'Success',
          middleText: 'Signed in successfully!',
          confirm: TextButton(
            onPressed: () {
              clearControllers();
              Get.back(result: {'email':email,'password':password});
              toggleAuthMode();
            },
            child: Text('Ok'),
          ),
        );
      } on DioException {
        Get.snackbar(
          'Error',
          'Sign up failed. Please try again.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } catch (e) {
        Get.snackbar(
          'Error',

          e.toString(),
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } finally {
        isLoading.value = false;
      }
    }
  }

  // Validators
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your name';
    }
    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    super.onClose();
  }
}
