import 'package:dartz/dartz.dart';
import '../../../export.dart';


abstract class IRSignalRepository {
  Future<Either<Failure, bool>> sendIRSignal(IRSignal signal);
  Future<Either<Failure, IRSignal>> learnIRSignal(Duration timeout);
  Future<Either<Failure, Map<String, IRSignal>>> getIRCodes(String deviceType, String brand);
}// TODO Implement this library.