import 'package:dartz/dartz.dart';
import '../../../export.dart';


class UpdateDevice implements UseCase<void, Device> {
  final DeviceRepository repository;

  UpdateDevice(this.repository);

  @override
  Future<Either<Failure, void>> call(Device device) async {
    return await repository.updateDevice(device);
  }
}// TODO Implement this library.