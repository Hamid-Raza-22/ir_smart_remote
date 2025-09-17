import 'package:equatable/equatable.dart';

class IRSignal extends Equatable {
  final String command;
  final int frequency;
  final List<int> pattern;

  const IRSignal({
    required this.command,
    required this.frequency,
    required this.pattern,
  });

  @override
  List<Object> get props => [command, frequency, pattern];
}// TODO Implement this library.