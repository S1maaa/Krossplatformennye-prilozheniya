import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/catalog_data.dart';
import '../../../models/feature_item.dart';

part 'catalog_event.dart';
part 'catalog_state.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc() : super(const CatalogInitial()) {
    on<LoadCatalogEvent>(_onLoadCatalog);
  }

  Future<void> _onLoadCatalog(
    LoadCatalogEvent event,
    Emitter<CatalogState> emit,
  ) async {
    emit(const CatalogLoading());
    try {
      await Future.delayed(const Duration(milliseconds: 1500));
      emit(const CatalogLoaded(catalogItems));
    } catch (_) {
      emit(const CatalogError('Не удалось загрузить каталог'));
    }
  }
}
