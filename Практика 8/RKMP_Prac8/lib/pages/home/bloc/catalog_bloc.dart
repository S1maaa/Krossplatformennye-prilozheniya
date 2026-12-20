import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/catalog_repository.dart';
import '../../../models/feature_item.dart';

part 'catalog_event.dart';
part 'catalog_state.dart';

@injectable
class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc(this.repository) : super(const CatalogInitial()) {
    on<LoadCatalogEvent>(_onLoadCatalog);
  }

  final CatalogRepository repository;

  Future<void> _onLoadCatalog(
    LoadCatalogEvent event,
    Emitter<CatalogState> emit,
  ) async {
    emit(const CatalogLoading());
    try {
      final items = await repository.fetchItems();
      emit(CatalogLoaded(items));
    } catch (_) {
      emit(const CatalogError('Не удалось загрузить каталог'));
    }
  }
}
