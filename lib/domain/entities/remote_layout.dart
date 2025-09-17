import 'package:equatable/equatable.dart';

class RemoteLayout extends Equatable {
  final String id;
  final String name;
  final String deviceType;
  final List<RemoteButton> buttons;

  const RemoteLayout({
    required this.id,
    required this.name,
    required this.deviceType,
    required this.buttons,
  });

  @override
  List<Object> get props => [id, name, deviceType, buttons];
}

class RemoteButton extends Equatable {
  final String id;
  final String label;
  final String command;
  final double x;
  final double y;
  final double width;
  final double height;

  const RemoteButton({
    required this.id,
    required this.label,
    required this.command,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  @override
  List<Object> get props => [id, label, command, x, y, width, height];
}// TODO Implement this library.