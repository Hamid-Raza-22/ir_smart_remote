import 'package:get/get.dart';
import '../../../export.dart';


class DeviceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DeviceController>(
          () => DeviceController(
        addDevice: Get.find<AddDevice>(),
        scanDevices: Get.find<ScanDevices>(),
        getIRCodes: Get.find<GetIRCodes>(),
      ),
      fenix: true, // TODO: fenix is not a valid parameter here.
    );
  }
}// TODO Implement this library.