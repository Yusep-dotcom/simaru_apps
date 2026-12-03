import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  static const Color _primary = Color(0xFF1E3A5F);
  static const Color _surface = Colors.white;
  static const Color _divider = Color(0xFFE8EAED);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _surface,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Dashboard',
          style: TextStyle(
            color: _primary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: _primary),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: _divider),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => 
            Text('Hai ${controller.username.value}')),
            const SizedBox(height: 10),
            Obx(() => 
            Text('Total User: ${controller.totalUser.value}')),
            const SizedBox(height: 10),
            Obx(() => 
            Text('Total Ruangan: ${controller.totalRuangan.value}')),
            const SizedBox(height: 10),
            Obx(() => 
            Text('Total Booking: ${controller.totalBooking.value}')),
            const SizedBox(height: 10),
            Obx(() => 
            Text('Ruangan Tersedia: ${controller.tersedia.value}')),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.offAllNamed('/login'),
              child: const Text('Logout (Ke Login)'),
            ),
          ],
        ),
      ),
    );
  }
}
