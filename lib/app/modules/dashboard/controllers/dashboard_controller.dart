import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:simaru/binding/dashboard.dart';

class DashboardController extends GetxController {
  final box = GetStorage();
  var username = ''.obs;
  var email = ''.obs;
  var token = ''.obs;
  final isLoading = false.obs;
  final totalUser = 0.obs;
  final totalRuangan = 0.obs;
  final totalBooking = 0.obs;
  final tersedia = 0.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    username.value = box.read('username') ?? '';
    email.value = box.read('email') ?? '';
    token.value = box.read('token') ?? '';
    dashboard();
  }

  void dashboard() async {
    try {
      if (isLoading.value) return;
      isLoading.value = true;
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/dashboard'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );

      final Map<String, dynamic> responseBody = json.decode(response.body);
      DashboardModel data = DashboardModel.fromJson(responseBody);

      if (response.statusCode == 200) {
        totalUser.value = data.totalUser;   
        totalRuangan.value = data.totalRuangan;
        totalBooking.value = data.totalBooking;
        tersedia.value = data.ruanganTersedia;
        isLoading.value = false;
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
      isLoading.value = true;
    }
  }
}
