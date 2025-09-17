import '../../../export.dart';


class IRSignalModel extends IRSignal {
  const IRSignalModel({
    required String command,
    required int frequency,
    required List<int> pattern,
  }) : super(
    command: command,
    frequency: frequency,
    pattern: pattern,
  );

  factory IRSignalModel.fromJson(Map<String, dynamic> json) {
    return IRSignalModel(
      command: json['command'],
      frequency: json['frequency'],
      pattern: List<int>.from(json['pattern']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'command': command,
      'frequency': frequency,
      'pattern': pattern,
    };
  }
}