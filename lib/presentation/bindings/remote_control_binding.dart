import 'package:get/get.dart';
import '../../../export.dart';


class RemoteControlBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RemoteControlController>(
          () => RemoteControlController(
        sendIRSignalUseCase: Get.find<SendIRSignal>(),
        irBlasterService: Get.find<IRBlasterService>(),
      ),
      fenix: true,
    );
  }
}