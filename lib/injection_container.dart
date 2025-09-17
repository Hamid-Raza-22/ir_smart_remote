import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sqflite/sqflite.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:path/path.dart';
import 'export.dart';
Future<void> init() async {
  // External dependencies
  final databasePath = await getDatabasesPath();
  final database = await openDatabase(
    join(databasePath, 'ir_remote.db'),
    version: 1,
    onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE devices(
          id TEXT PRIMARY KEY,
          name TEXT,
          type TEXT,
          brand TEXT,
          model TEXT,
          ir_codes TEXT,
          is_favorite INTEGER,
          created_at TEXT,
          updated_at TEXT
        )
      ''');
    },
  );

  Get.lazyPut(() => database);
  Get.lazyPut(() => GetStorage());
  Get.lazyPut(() => Connectivity());

  // Core
  Get.lazyPut<NetworkInfo>(() => NetworkInfoImpl(Get.find()));
  Get.lazyPut<IRBlasterService>(() => IRBlasterService());

  // Data sources
  Get.lazyPut<DeviceLocalDataSource>(
        () => DeviceLocalDataSourceImpl(database: Get.find()), fenix: true,
  );
  Get.lazyPut<PreferenceLocalDataSource>(
        () => PreferenceLocalDataSourceImpl(storage: Get.find()), fenix: true,
  );
  Get.lazyPut<IRCodesRemoteDataSource>(
        () => IRCodesRemoteDataSourceImpl(), fenix: true,
  );

  // Repositories
  Get.lazyPut<DeviceRepository>(
        () => DeviceRepositoryImpl(
      localDataSource: Get.find(),
      networkInfo: Get.find(),
    ), fenix: true,
  );
  Get.lazyPut<IRSignalRepository>(
        () => IRSignalRepositoryImpl(
      remoteDataSource: Get.find(),
      irBlasterService: Get.find(),
    ), fenix: true,
  );

  // Use cases - Device
  Get.lazyPut(() => AddDevice(Get.find()), fenix: true);
  Get.lazyPut(() => DeleteDevice(Get.find()), fenix: true);
  Get.lazyPut(() => GetDevices(Get.find()), fenix: true);
  Get.lazyPut(() => ScanDevices(Get.find()), fenix: true);
  Get.lazyPut(() => UpdateDevice(Get.find()), fenix: true);

  // Use cases - IR Signal
  Get.lazyPut(() => SendIRSignal(Get.find()), fenix: true);
  Get.lazyPut(() => LearnIRSignal(Get.find()), fenix: true);
  Get.lazyPut(() => GetIRCodes(Get.find()), fenix: true);
}