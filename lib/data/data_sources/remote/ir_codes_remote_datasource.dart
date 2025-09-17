import '../../../export.dart';


abstract class IRCodesRemoteDataSource {
  Future<Map<String, IRSignal>> getIRCodes(String deviceType, String brand);
}

class IRCodesRemoteDataSourceImpl implements IRCodesRemoteDataSource {
  @override
  Future<Map<String, IRSignal>> getIRCodes(String deviceType, String brand) async {
    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 500));

    final codes = IRCodesDatabase.database[deviceType]?[brand];
    if (codes != null) {
      return codes.map((key, value) => MapEntry(
        key,
        IRSignal(
          command: key,
          frequency: value.frequency,
          pattern: value.pattern,
        ),
      ));
    }
    return {};
  }
}