part of 'catalog_bloc.dart';

@immutable
sealed class CatalogEvent {
  const CatalogEvent();
}

final class LoadCatalogEvent extends CatalogEvent {
  const LoadCatalogEvent();
}
