import 'package:dartz/dartz.dart';
import '../../../export.dart';

class GetIRCodesParams {
  final String deviceType;
  final String brand;

  GetIRCodesParams({
    required this.deviceType,
    required this.brand,
  });
}

class GetIRCodes implements UseCase<Map<String, IRSignal>, GetIRCodesParams> {
  final IRSignalRepository repository;

  GetIRCodes(this.repository);

  @override
  Future<Either<Failure, Map<String, IRSignal>>> call(GetIRCodesParams params) async {
    return await repository.getIRCodes(params.deviceType, params.brand);
  }
}// TODO Implement this library.