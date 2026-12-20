import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../models/feature_item.dart';
import 'catalog_database.dart';

// прослойка: блок не знает про drift
@lazySingleton
class CatalogRepository {
  CatalogRepository(this._db);

  final AppDatabase _db;

  FeatureItem _map(CatalogEntry row) {
    return FeatureItem(
      id: row.id,
      title: row.title,
      subtitle: row.subtitle,
      details: row.details,
      iconName: row.iconName,
      poster: row.poster,
    );
  }

  CatalogEntriesCompanion _toCompanion(FeatureItem item) {
    return CatalogEntriesCompanion(
      id: item.id == 0 ? const Value.absent() : Value(item.id),
      title: Value(item.title),
      subtitle: Value(item.subtitle),
      details: Value(item.details),
      iconName: Value(item.iconName),
      poster: Value(item.poster),
    );
  }

  // read: все пункты списка
  Future<List<FeatureItem>> fetchItems() async {
    final rows = await _db.select(_db.catalogEntries).get();
    return rows.map(_map).toList();
  }

  // create
  Future<int> insertItem(FeatureItem item) {
    return _db.into(_db.catalogEntries).insert(_toCompanion(item));
  }

  // update
  Future<bool> updateItem(FeatureItem item) {
    return _db.update(_db.catalogEntries).replace(_toCompanion(item));
  }

  // delete
  Future<int> deleteItem(int id) {
    return (_db.delete(_db.catalogEntries)..where((t) => t.id.equals(id))).go();
  }
}
