import 'package:equatable/equatable.dart';

enum DeviceType { tv, ac, fan, setTopBox, projector, soundBar, other }

class Device extends Equatable {
  final String id;
  final String name;
  final DeviceType type;
  final String brand;
  final String? model;
  final Map<String, String> irCodes;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Device({
    required this.id,
    required this.name,
    required this.type,
    required this.brand,
    this.model,
    required this.irCodes,
    this.isFavorite = false,
    required this.createdAt,
    required this.updatedAt,
  });

  Device copyWith({
    String? id,
    String? name,
    DeviceType? type,
    String? brand,
    String? model,
    Map<String, String>? irCodes,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Device(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      irCodes: irCodes ?? this.irCodes,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    type,
    brand,
    model,
    irCodes,
    isFavorite,
    createdAt,
    updatedAt,
  ];
}// TODO Implement this library.