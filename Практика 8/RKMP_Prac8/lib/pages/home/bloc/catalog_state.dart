part of 'catalog_bloc.dart';

@immutable
sealed class CatalogState {
  const CatalogState();
}

final class CatalogInitial extends CatalogState {
  const CatalogInitial();
}

final class CatalogLoading extends CatalogState {
  const CatalogLoading();
}

final class CatalogLoaded extends CatalogState {
  const CatalogLoaded(this.items);

  final List<FeatureItem> items;
}

final class CatalogError extends CatalogState {
  const CatalogError(this.message);

  final String message;
}
