import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import '../../../export.dart';


class DeviceRepositoryImpl implements DeviceRepository {
  final DeviceLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  DeviceRepositoryImpl({
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Device>>> getDevices() async {
    try {
      final devices = await localDataSource.getDevices();
      return Right(devices);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Device>> getDevice(String id) async {
    try {
      final device = await localDataSource.getDevice(id);
      return Right(device);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addDevice(Device device) async {
    try {
      final deviceModel = DeviceModel.fromEntity(device);
      await localDataSource.addDevice(deviceModel);
      return Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateDevice(Device device) async {
    try {
      final deviceModel = DeviceModel.fromEntity(device);
      await localDataSource.updateDevice(deviceModel);
      return Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteDevice(String id) async {
    try {
      await localDataSource.deleteDevice(id);
      return Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Device>>> scanDevices() async {
    // Simulate device scanning
    await Future.delayed(Duration(seconds: 2));

    // Return mock discovered devices
    final devices = [
      Device(
        id: Uuid().v4(),
        name: 'Living Room TV',
        type: DeviceType.tv,
        brand: 'Samsung',
        model: 'UN55RU7100',
        irCodes: {},
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Device(
        id: Uuid().v4(),
        name: 'Bedroom AC',
        type: DeviceType.ac,
        brand: 'Gree',
        model: 'GWH12',
        irCodes: {},
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];

    return Right(devices);
  }
}