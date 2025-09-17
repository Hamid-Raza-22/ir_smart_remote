import 'package:dartz/dartz.dart';
import '../../../export.dart';


class DeleteDevice implements UseCase<void, String> {
  final DeviceRepository repository;

  DeleteDevice(this.repository);

  @override
  Future<Either<Failure, void>> call(String id) async {
    return await repository.deleteDevice(id);
  }
}// TODO Implement this library.