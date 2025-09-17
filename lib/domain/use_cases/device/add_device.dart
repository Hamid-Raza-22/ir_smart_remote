import 'package:dartz/dartz.dart';
import '../../../export.dart';


class AddDevice implements UseCase<void, Device> {
  final DeviceRepository repository;

  AddDevice(this.repository);

  @override
  Future<Either<Failure, void>> call(Device device) async {
    return await repository.addDevice(device);
  }
}// TODO Implement this library.