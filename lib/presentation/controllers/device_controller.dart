import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../export.dart';


class DeviceController extends GetxController {
  final AddDevice addDevice;
  final ScanDevices scanDevices;
  final GetIRCodes getIRCodes;

  DeviceController({
    required this.addDevice,
    required this.scanDevices,
    required this.getIRCodes,
  });

  final _isScanning = false.obs;
  final _scannedDevices = <Device>[].obs;
  final _selectedDeviceType = DeviceType.tv.obs;
  final _selectedBrand = ''.obs;
  final _deviceName = ''.obs;
  final _deviceModel = ''.obs;

  bool get isScanning => _isScanning.value;
  List<Device> get scannedDevices => _scannedDevices;
  DeviceType get selectedDeviceType => _selectedDeviceType.value;
  String get selectedBrand => _selectedBrand.value;
  String get deviceName => _deviceName.value;
  String get deviceModel => _deviceModel.value;

  void setDeviceType(DeviceType type) {
    _selectedDeviceType.value = type;
    _selectedBrand.value = '';
  }

  void setBrand(String brand) {
    _selectedBrand.value = brand;
  }

  void setDeviceName(String name) {
    _deviceName.value = name;
  }

  void setDeviceModel(String model) {
    _deviceModel.value = model;
  }

  Future<void> startDeviceScan() async {
    _isScanning.value = true;
    _scannedDevices.clear();

    final result = await scanDevices(NoParams());

    result.fold(
          (failure) {
        Get.snackbar(
          'Scan Failed',
          'Failed to scan for devices',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
          (devices) {
        _scannedDevices.value = devices;
      },
    );

    _isScanning.value = false;
  }

  Future<void> saveDevice() async {
    if (_deviceName.value.isEmpty || _selectedBrand.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all required fields',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final deviceTypeStr = _selectedDeviceType.value.toString().split('.').last.toUpperCase();
    final irCodesResult = await getIRCodes(GetIRCodesParams(
      deviceType: deviceTypeStr == 'SETTOPBOX' ? 'SET_TOP_BOX' : deviceTypeStr,
      brand: _selectedBrand.value,
    ));

    Map<String, String> irCodes = {};
    irCodesResult.fold(
          (failure) => {},
          (codes) {
        irCodes = codes.map((key, value) => MapEntry(
          key,
          '${value.frequency}:${value.pattern.join(',')}',
        ));
      },
    );

    final newDevice = Device(
      id: Uuid().v4(),
      name: _deviceName.value,
      type: _selectedDeviceType.value,
      brand: _selectedBrand.value,
      model: _deviceModel.value.isEmpty ? null : _deviceModel.value,
      irCodes: irCodes,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final result = await addDevice(newDevice);

    result.fold(
          (failure) {
        Get.snackbar(
          'Error',
          'Failed to save device',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
          (_) {
        Get.back();
        Get.snackbar(
          'Success',
          'Device added successfully',
          snackPosition: SnackPosition.BOTTOM,
        );
        // Refresh home page devices
        Get.find<HomeController>().loadDevices();
      },
    );
  }
}// TODO Implement this library.