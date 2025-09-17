import 'package:dartz/dartz.dart';
import '../../../export.dart';


class LearnIRSignalParams {
  final Duration timeout;
  LearnIRSignalParams({required this.timeout});
}

class LearnIRSignal implements UseCase<IRSignal, LearnIRSignalParams> {
  final IRSignalRepository repository;

  LearnIRSignal(this.repository);

  @override
  Future<Either<Failure, IRSignal>> call(LearnIRSignalParams params) async {
    return await repository.learnIRSignal(params.timeout);
  }
}// TODO Implement this library.