import 'package:dartz/dartz.dart';
import '../../../export.dart';


class ScanDevices implements UseCase<List<Device>, NoParams> {
  final DeviceRepository repository;

  ScanDevices(this.repository);

  @override
  Future<Either<Failure, List<Device>>> call(NoParams params) async {
    return await repository.scanDevices();
  }
}// TODO Implement this library.