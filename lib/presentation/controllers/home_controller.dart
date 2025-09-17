import 'package:get/get.dart';
import 'package:dartz/dartz.dart';
import '../../export.dart';

class HomeController extends GetxController {
  final GetDevices getDevices;
  final DeleteDevice deleteDevice;
  final UpdateDevice updateDevice;

  HomeController({
    required this.getDevices,
    required this.deleteDevice,
    required this.updateDevice,
  });

  final _devices = <Device>[].obs;
  final _favoriteDevices = <Device>[].obs;
  final _isLoading = false.obs;
  final _errorMessage = ''.obs;
  final _searchQuery = ''.obs;
  final _selectedDeviceType = Rxn<DeviceType>();

  List<Device> get devices => _devices;
  List<Device> get favoriteDevices => _favoriteDevices;
  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;
  String get searchQuery => _searchQuery.value;
  DeviceType? get selectedDeviceType => _selectedDeviceType.value;

  List<Device> get filteredDevices {
    var filtered = _devices.where((device) {
      final matchesSearch = device.name
          .toLowerCase()
          .contains(_searchQuery.value.toLowerCase()) ||
          device.brand.toLowerCase().contains(_searchQuery.value.toLowerCase());

      final matchesType = _selectedDeviceType.value == null ||
          device.type == _selectedDeviceType.value;

      return matchesSearch && matchesType;
    }).toList();

    return filtered;
  }

  @override
  void onInit() {
    super.onInit();
    loadDevices();
  }

  Future<void> loadDevices() async {
    _isLoading.value = true;
    _errorMessage.value = '';

    final Either<Failure, List<Device>> result =
    await getDevices(NoParams());

    result.fold(
          (failure) {
        _errorMessage.value = _mapFailureToMessage(failure);
        _isLoading.value = false;
      },
          (devices) {
        _devices.value = devices;
        _favoriteDevices.value =
            devices.where((d) => d.isFavorite).toList();
        _isLoading.value = false;
      },
    );
  }

  Future<void> removeDevice(String deviceId) async {
    final result = await deleteDevice(deviceId);

    result.fold(
          (failure) {
        Get.snackbar(
          'Error',
          _mapFailureToMessage(failure),
          snackPosition: SnackPosition.BOTTOM,
        );
      },
          (_) {
        _devices.removeWhere((device) => device.id == deviceId);
        _favoriteDevices.removeWhere((device) => device.id == deviceId);
        Get.snackbar(
          'Success',
          'Device removed successfully',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );
  }

  Future<void> toggleFavorite(Device device) async {
    final updatedDevice = device.copyWith(isFavorite: !device.isFavorite);
    final result = await updateDevice(updatedDevice);

    result.fold(
          (failure) {
        Get.snackbar(
          'Error',
          _mapFailureToMessage(failure),
          snackPosition: SnackPosition.BOTTOM,
        );
      },
          (_) {
        final index = _devices.indexWhere((d) => d.id == device.id);
        if (index != -1) {
          _devices[index] = updatedDevice;
          if (updatedDevice.isFavorite) {
            _favoriteDevices.add(updatedDevice);
          } else {
            _favoriteDevices.removeWhere((d) => d.id == device.id);
          }
        }
      },
    );
  }

  void setSearchQuery(String query) {
    _searchQuery.value = query;
  }

  void setDeviceTypeFilter(DeviceType? type) {
    _selectedDeviceType.value = type;
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure _:
        return 'Server error occurred';
      case CacheFailure _:
        return 'Cache error occurred';
      default:
        return 'Unexpected error occurred';
    }
  }
}// TODO Implement this library.