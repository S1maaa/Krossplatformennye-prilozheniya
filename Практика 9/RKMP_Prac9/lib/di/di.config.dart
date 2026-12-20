// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:prac2/data/catalog_database.dart' as _i738;
import 'package:prac2/data/catalog_repository.dart' as _i529;
import 'package:prac2/pages/home/bloc/catalog_bloc.dart' as _i165;
import 'package:prac2/theme/theme_cubit.dart' as _i239;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i239.ThemeCubit>(() => _i239.ThemeCubit());
    gh.lazySingleton<_i738.AppDatabase>(() => _i738.AppDatabase());
    gh.lazySingleton<_i529.CatalogRepository>(
      () => _i529.CatalogRepository(gh<_i738.AppDatabase>()),
    );
    gh.factory<_i165.CatalogBloc>(
      () => _i165.CatalogBloc(gh<_i529.CatalogRepository>()),
    );
    return this;
  }
}
