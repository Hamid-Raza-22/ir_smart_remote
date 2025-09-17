import 'package:get/get.dart';
import '../../../export.dart';


class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
          () => HomeController(
        getDevices: Get.find<GetDevices>(),
        deleteDevice: Get.find<DeleteDevice>(),
        updateDevice: Get.find<UpdateDevice>(),
      ),
      fenix: true,
    );
  }
}// TODO Implement this library.