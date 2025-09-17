import 'package:dartz/dartz.dart';
import '../../../export.dart';


class GetDevices implements UseCase<List<Device>, NoParams> {
  final DeviceRepository repository;

  GetDevices(this.repository);

  @override
  Future<Either<Failure, List<Device>>> call(NoParams params) async {
    return await repository.getDevices();
  }
}// TODO Implement this library.