import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:async';

class IRBlasterService extends GetxService {
  static const platform = MethodChannel('com.hamid.ir_smart_remote/ir_blaster');

  final _hasIRBlaster = false.obs;
  final _isTransmitting = false.obs;
  Timer? _continuousTimer;

  bool get hasIRBlaster => _hasIRBlaster.value;
  bool get isTransmitting => _isTransmitting.value;

  @override
  void onInit() {
    super.onInit();
    checkIRBlasterAvailability();
  }

  Future<void> checkIRBlasterAvailability() async {
    try {
      final bool result = await platform.invokeMethod('hasIRBlaster');
      _hasIRBlaster.value = result;
    } on PlatformException catch (e) {
      print("Failed to check IR Blaster: '${e.message}'.");
      _hasIRBlaster.value = false;
    }
  }

  Future<bool> transmitIRSignal({
    required int frequency,
    required List<int> pattern,
  }) async {
    if (!_hasIRBlaster.value) {
      Get.snackbar(
        'IR Blaster Not Available',
        'Your device does not support IR blaster',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    _isTransmitting.value = true;

    try {
      final bool result = await platform.invokeMethod('transmit', {
        'frequency': frequency,
        'pattern': pattern,
      });

      _isTransmitting.value = false;
      return result;
    } on PlatformException catch (e) {
      print("Failed to transmit IR signal: '${e.message}'.");
      _isTransmitting.value = false;
      return false;
    }
  }

  void startContinuousTransmit({
    required int frequency,
    required List<int> pattern,
  }) {
    _continuousTimer?.cancel();
    _continuousTimer = Timer.periodic(Duration(milliseconds: 100), (timer) {
      transmitIRSignal(frequency: frequency, pattern: pattern);
    });
  }

  void stopContinuousTransmit() {
    _continuousTimer?.cancel();
    _continuousTimer = null;
  }

  Future<Map<String, dynamic>?> learnIRSignal({
    required Duration timeout,
  }) async {
    if (!_hasIRBlaster.value) {
      return null;
    }

    try {
      final Map<dynamic, dynamic>? result = await platform.invokeMethod(
        'learnSignal',
        {'timeout': timeout.inMilliseconds},
      );

      if (result != null) {
        return Map<String, dynamic>.from(result);
      }
      return null;
    } on PlatformException catch (e) {
      print("Failed to learn IR signal: '${e.message}'.");
      return null;
    }
  }

  @override
  void onClose() {
    _continuousTimer?.cancel();
    super.onClose();
  }
}