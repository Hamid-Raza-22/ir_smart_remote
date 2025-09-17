import 'package:get/get.dart';
import '../../../export.dart';


class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.ADD_DEVICE,
      page: () => AddDevicePage(),
      binding: DeviceBinding(),
    ),
    GetPage(
      name: Routes.DEVICE_DETAIL,
      page: () => DeviceDetailPage(),
      binding: DeviceBinding(),
    ),
    GetPage(
      name: Routes.REMOTE_CONTROL,
      page: () => RemoteControlPage(),
      binding: RemoteControlBinding(),
    ),
    GetPage(
      name: Routes.SETTINGS,
      page: () => SettingsPage(),
    ),
  ];
}// TODO Implement this library.