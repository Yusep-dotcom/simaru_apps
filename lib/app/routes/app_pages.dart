import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/dashboard/bindings/dashboard_binding.dart';
import '../modules/dashboard/views/dashboard_page.dart';
import '../modules/home/main_page.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_page.dart';
import '../modules/notif/bindings/notif_binding.dart';
import '../modules/notif/views/notif_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/rekap/bindings/rekap_binding.dart';
import '../modules/rekap/views/rekap_view.dart';
import '../modules/register/bindings/register_binding.dart';
import '../modules/register/views/register_page.dart';

part 'app_routes.dart';

class AppPages {
  static const initial = '/login';

  static final routes = [
    GetPage(name: '/', page: () => const MainPage(), binding: HomeBinding()),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardPage(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: '/register',
      page: () => const RegisterPage(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.NOTIF,
      page: () => const NotifView(),
      binding: NotifBinding(),
    ),
    GetPage(
      name: _Paths.REKAP,
      page: () => const RekapView(),
      binding: RekapBinding(),
    ),
  ];
}
