import 'package:sqflite/sqflite.dart';
import '../../../export.dart';


abstract class DeviceLocalDataSource {
  Future<List<DeviceModel>> getDevices();
  Future<DeviceModel> getDevice(String id);
  Future<void> addDevice(DeviceModel device);
  Future<void> updateDevice(DeviceModel device);
  Future<void> deleteDevice(String id);
}

class DeviceLocalDataSourceImpl implements DeviceLocalDataSource {
  final Database database;

  DeviceLocalDataSourceImpl({required this.database});

  @override
  Future<List<DeviceModel>> getDevices() async {
    try {
      final maps = await database.query('devices');
      return List.generate(maps.length, (i) {
        return DeviceModel.fromJson(maps[i]);
      });
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<DeviceModel> getDevice(String id) async {
    try {
      final maps = await database.query(
        'devices',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return DeviceModel.fromJson(maps.first);
      } else {
        throw CacheException();
      }
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> addDevice(DeviceModel device) async {
    try {
      await database.insert(
        'devices',
        device.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> updateDevice(DeviceModel device) async {
    try {
      await database.update(
        'devices',
        device.toJson(),
        where: 'id = ?',
        whereArgs: [device.id],
      );
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> deleteDevice(String id) async {
    try {
      await database.delete(
        'devices',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw CacheException();
    }
  }
}