import 'package:dartz/dartz.dart';
import '../../../export.dart';


class SendIRSignal implements UseCase<bool, IRSignal> {
  final IRSignalRepository repository;

  SendIRSignal(this.repository);

  @override
  Future<Either<Failure, bool>> call(IRSignal signal) async {
    return await repository.sendIRSignal(signal);
  }
}// TODO Implement this library.