import 'package:dartz/dartz.dart';
import '../../../export.dart';


class IRSignalRepositoryImpl implements IRSignalRepository {
  final IRCodesRemoteDataSource remoteDataSource;
  final IRBlasterService irBlasterService;

  IRSignalRepositoryImpl({
    required this.remoteDataSource,
    required this.irBlasterService,
  });

  @override
  Future<Either<Failure, bool>> sendIRSignal(IRSignal signal) async {
    try {
      final result = await irBlasterService.transmitIRSignal(
        frequency: signal.frequency,
        pattern: signal.pattern,
      );
      return Right(result);
    } on IRBlasterException {
      return Left(IRBlasterFailure());
    }
  }

  @override
  Future<Either<Failure, IRSignal>> learnIRSignal(Duration timeout) async {
    try {
      final result = await irBlasterService.learnIRSignal(timeout: timeout);
      if (result != null) {
        return Right(IRSignal(
          command: 'LEARNED',
          frequency: result['frequency'],
          pattern: List<int>.from(result['pattern']),
        ));
      }
      return Left(IRBlasterFailure());
    } on IRBlasterException {
      return Left(IRBlasterFailure());
    }
  }

  @override
  Future<Either<Failure, Map<String, IRSignal>>> getIRCodes(
      String deviceType,
      String brand,
      ) async {
    try {
      final codes = await remoteDataSource.getIRCodes(deviceType, brand);
      return Right(codes);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}