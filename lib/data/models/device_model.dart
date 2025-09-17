import 'dart:convert';
import '../../../export.dart';


class DeviceModel extends Device {
  const DeviceModel({
    required String id,
    required String name,
    required DeviceType type,
    required String brand,
    String? model,
    required Map<String, String> irCodes,
    bool isFavorite = false,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
    id: id,
    name: name,
    type: type,
    brand: brand,
    model: model,
    irCodes: irCodes,
    isFavorite: isFavorite,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );

  factory DeviceModel.fromJson(Map<String, dynamic> json) {
    return DeviceModel(
      id: json['id'],
      name: json['name'],
      type: DeviceType.values.firstWhere(
            (e) => e.toString() == 'DeviceType.${json['type']}',
      ),
      brand: json['brand'],
      model: json['model'],
      irCodes: Map<String, String>.from(jsonDecode(json['ir_codes'])),
      isFavorite: json['is_favorite'] == 1,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.toString().split('.').last,
      'brand': brand,
      'model': model,
      'ir_codes': jsonEncode(irCodes),
      'is_favorite': isFavorite ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory DeviceModel.fromEntity(Device device) {
    return DeviceModel(
      id: device.id,
      name: device.name,
      type: device.type,
      brand: device.brand,
      model: device.model,
      irCodes: device.irCodes,
      isFavorite: device.isFavorite,
      createdAt: device.createdAt,
      updatedAt: device.updatedAt,
    );
  }
}