import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

import 'catalog_data.dart';

part 'catalog_database.g.dart';

// таблица пунктов каталога, путь к изображению хранится строкой
class CatalogEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get subtitle => text()();
  TextColumn get details => text()();
  TextColumn get iconName => text()();
  TextColumn get poster => text()();
}

@lazySingleton
@DriftDatabase(tables: [CatalogEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  // для тестов: память, без файла на диске
  AppDatabase.forExecutor(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        await batch((batch) {
          for (final item in catalogItems) {
            batch.insert(
              catalogEntries,
              CatalogEntriesCompanion.insert(
                title: item.title,
                subtitle: item.subtitle,
                details: item.details,
                iconName: item.iconName,
                poster: item.poster,
              ),
            );
          }
        });
      },
    );
  }
}

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'mobile_os_catalog',
    native: const DriftNativeOptions(
      databaseDirectory: getApplicationSupportDirectory,
    ),
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
