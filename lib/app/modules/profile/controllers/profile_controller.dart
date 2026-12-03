import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

import 'package:simaru/app/models/user_model.dart';

class ProfileController extends GetxController {
  final box = GetStorage();

  final user = Rxn<UserModel>();
  final isLoading = true.obs;
  final errorMessage = ''.obs;
  final isLoggingOut = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final userId = box.read('user_id');
      if (userId == null) {
        errorMessage.value = 'Silakan login kembali untuk memuat profil.';
        return;
      }

      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/users/$userId'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer ${box.read('token') ?? ''}',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        user.value = UserModel.fromJson(data);
      } else {
        errorMessage.value =
            'Gagal memuat profil (Error: ${response.statusCode})';
      }
    } catch (e) {
      errorMessage.value = 'Terjadi kesalahan koneksi: $e';
      debugPrint(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    if (isLoggingOut.value) return;
    isLoggingOut.value = true;

    String? logoutWarning;
    final token = box.read('token')?.toString() ?? '';

    if (token.isNotEmpty) {
      try {
        final response = await http.post(
          Uri.parse('http://127.0.0.1:8000/api/logout'),
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );
        if (response.statusCode < 200 || response.statusCode >= 300) {
          logoutWarning =
              'Server tidak dapat mengakhiri sesi (${response.statusCode}).';
        }
      } catch (error) {
        logoutWarning =
            'Server tidak dapat dihubungi, sesi lokal tetap dihapus.';
        debugPrint('Logout request failed: $error');
      }
    }

    await box.remove('token');
    await box.remove('user_id');
    await box.remove('username');
    await box.remove('email');
    user.value = null;
    isLoggingOut.value = false;

    Get.offAllNamed('/login');
    Get.snackbar(
      logoutWarning == null ? 'Berhasil keluar' : 'Sesi lokal dihapus',
      logoutWarning ?? 'Anda telah keluar dari akun.',
      snackPosition: SnackPosition.TOP,
    );
  }
}
