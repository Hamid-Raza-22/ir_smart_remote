import 'package:get/get.dart';
import '../../../export.dart';


class RemoteControlController extends GetxController {
  final SendIRSignal sendIRSignalUseCase;
  final IRBlasterService irBlasterService;

  RemoteControlController({
    required this.sendIRSignalUseCase,
    required this.irBlasterService,
  });

  final _currentDevice = Rxn<Device>();
  final _isTransmitting = false.obs;
  final _currentTemperature = 24.obs;
  final _currentMode = 'COOL'.obs;
  final _currentFanSpeed = 'AUTO'.obs;

  Device? get currentDevice => _currentDevice.value;
  bool get isTransmitting => _isTransmitting.value;
  int get currentTemperature => _currentTemperature.value;
  String get currentMode => _currentMode.value;
  String get currentFanSpeed => _currentFanSpeed.value;

  void setDevice(Device device) {
    _currentDevice.value = device;
  }

  Future<void> sendSignal(String command) async {
    if (_currentDevice.value == null) return;

    final deviceType = _currentDevice.value!.type.toString().split('.').last.toUpperCase();
    final brand = _currentDevice.value!.brand;

    final irCode = IRCodesDatabase.getIRCode(deviceType, brand, command);

    if (irCode != null) {
      _isTransmitting.value = true;

      final signal = IRSignal(
        command: command,
        frequency: irCode.frequency,
        pattern: irCode.pattern,
      );

      await sendIRSignalUseCase(signal);
      _isTransmitting.value = false;
    }
  }

  void startContinuousSignal(String command) {
    if (_currentDevice.value == null) return;

    final deviceType = _currentDevice.value!.type.toString().split('.').last.toUpperCase();
    final brand = _currentDevice.value!.brand;

    final irCode = IRCodesDatabase.getIRCode(deviceType, brand, command);

    if (irCode != null) {
      irBlasterService.startContinuousTransmit(
        frequency: irCode.frequency,
        pattern: irCode.pattern,
      );
    }
  }

  void stopContinuousSignal() {
    irBlasterService.stopContinuousTransmit();
  }

  void increaseTemperature() {
    if (_currentTemperature.value < 30) {
      _currentTemperature.value++;
    }
  }

  void decreaseTemperature() {
    if (_currentTemperature.value > 16) {
      _currentTemperature.value--;
    }
  }

  void setMode(String mode) {
    _currentMode.value = mode;
  }

  void setFanSpeed(String speed) {
    _currentFanSpeed.value = speed;
  }
}// TODO Implement this library.