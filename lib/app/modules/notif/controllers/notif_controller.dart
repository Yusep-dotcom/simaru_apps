import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationItem {
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final int type; // 1 = info, 2 = promo, 3 = transaksi, 4 = peringatan
  final bool isRead;

  NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.type,
    this.isRead = false,
  });
}

class NotifController extends GetxController {
  // ===== Filter tab =====
  final selectedFilter = 0.obs; // 0 = Semua, 1 = Belum Dibaca, 2 = Penting

  // ===== Data dummy (UI only) =====
  final List<NotificationItem> notifications = [
    NotificationItem(
      title: 'Promo Spesial 50%',
      message: 'Diskon 50% untuk semua transaksi hari ini. Jangan sampai terlewat!',
      time: '5 menit lalu',
      icon: Icons.local_offer,
      type: 2,
    ),
    NotificationItem(
      title: 'Transaksi Berhasil',
      message: 'Pembayaran sebesar Rp 150.000 telah berhasil diproses.',
      time: '30 menit lalu',
      icon: Icons.check_circle,
      type: 3,
      isRead: true,
    ),
    NotificationItem(
      title: 'Peringatan Keamanan',
      message: 'Ada upaya login dari perangkat yang tidak dikenal. Segera ganti password.',
      time: '2 jam lalu',
      icon: Icons.warning_amber_rounded,
      type: 4,
    ),
    NotificationItem(
      title: 'Update Aplikasi',
      message: 'Versi baru 2.1.0 sudah tersedia. Update sekarang untuk fitur terbaru.',
      time: '5 jam lalu',
      icon: Icons.system_update,
      type: 1,
      isRead: true,
    ),
    NotificationItem(
      title: 'Pengingat Tagihan',
      message: 'Tagihan listrik bulan ini akan jatuh tempo dalam 3 hari.',
      time: '1 hari lalu',
      icon: Icons.notifications_active,
      type: 4,
    ),
  ].obs;

  // ===== Getters =====
  int get unreadCount => notifications.where((n) => !n.isRead).length;

  List<NotificationItem> get filteredNotifications {
    switch (selectedFilter.value) {
      case 1:
        return notifications.where((n) => !n.isRead).toList();
      case 2:
        return notifications.where((n) => n.type == 4 || n.type == 2).toList();
      default:
        return notifications;
    }
  }

  // ===== Actions =====
  void changeFilter(int index) {
    selectedFilter.value = index;
  }

  void markAsRead(int index) {
    final item = notifications[index];
    notifications[index] = NotificationItem(
      title: item.title,
      message: item.message,
      time: item.time,
      icon: item.icon,
      type: item.type,
      isRead: true,
    );
  }

  void markAllAsRead() {
    for (var i = 0; i < notifications.length; i++) {
      final item = notifications[i];
      notifications[i] = NotificationItem(
        title: item.title,
        message: item.message,
        time: item.time,
        icon: item.icon,
        type: item.type,
        isRead: true,
      );
    }
  }

  void deleteNotification(int index) {
    notifications.removeAt(index);
  }
}