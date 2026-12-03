import 'package:flutter/material.dart';
import 'package:simaru/app/modules/notif/views/notif_view.dart';
import 'package:simaru/app/modules/profile/views/profile_view.dart';
import 'package:simaru/app/modules/dashboard/views/dashboard_page.dart';
import 'package:simaru/app/modules/rekap/views/rekap_view.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  final List<Widget> widgetOptions = [
    const DashboardPage(),
    const RekapView(),
    const NotifView(),
    const ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFFF5F5F5),
        child: widgetOptions.elementAt(currentIndex),
      ),

      // Navbar bawah dengan 3 menu
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // 
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF5656B4),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline), 
            label: 'Transaction',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notification',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
