import 'package:get/get.dart';
import 'package:simaru/app/modules/dashboard/bindings/dashboard_binding.dart';
import 'package:simaru/app/modules/notif/bindings/notif_binding.dart';
import 'package:simaru/app/modules/profile/bindings/profile_binding.dart';
import 'package:simaru/app/modules/rekap/bindings/rekap_binding.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    DashboardBinding().dependencies();
    NotifBinding().dependencies();
    ProfileBinding().dependencies();
    RekapBinding().dependencies();
  }
}
