import 'package:dartz/dartz.dart';
import '../../../export.dart';


abstract class DeviceRepository {
  Future<Either<Failure, List<Device>>> getDevices();
  Future<Either<Failure, Device>> getDevice(String id);
  Future<Either<Failure, void>> addDevice(Device device);
  Future<Either<Failure, void>> updateDevice(Device device);
  Future<Either<Failure, void>> deleteDevice(String id);
  Future<Either<Failure, List<Device>>> scanDevices();
}// TODO Implement this library.