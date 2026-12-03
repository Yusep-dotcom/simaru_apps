import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  var emailController = TextEditingController();
  var passController = TextEditingController();
  final box = GetStorage();

  void login() async {
    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text,
          'password': passController.text,
        }),
      );

      final responseBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        box.write('username', responseBody['user']['name']);
        box.write('email', responseBody['user']['email']);
        box.write('user_id', responseBody['user']['id']);
        box.write('token', responseBody['access_token']);
        Get.offAllNamed('/');
        Get.snackbar(
          'Succes',

          'Selamat Datang,  ${responseBody['user']['name']}',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Error',
          'Username atau Password salah ' + responseBody['message'],
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('error: $e');
    }
  }
}
