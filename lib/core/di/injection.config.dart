// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/about_us/data/data_sources/about_us_remote_data_source.dart'
    as _i492;
import '../../features/about_us/data/repositories/about_us_repository_imp.dart'
    as _i822;
import '../../features/about_us/domain/repositories/about_us_repository.dart'
    as _i752;
import '../../features/about_us/domain/use_cases/about_us_usecase.dart' as _i73;
import '../../features/home/data/data_sources/home_remote_data_source.dart'
    as _i350;
import '../../features/home/data/repositories/home_repository_imp.dart'
    as _i758;
import '../../features/home/domain/repositories/home_repository.dart' as _i0;
import '../../features/home/domain/use_cases/get_news_usecase.dart' as _i1024;
import '../../features/home/domain/use_cases/get_prices_usecase.dart' as _i139;
import '../../features/home/presentation/bloc/home_bloc.dart' as _i202;
import '../datasources/hive_helper.dart' as _i330;
import '../network/http_client.dart' as _i1069;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i330.HiveHelper>(() => _i330.HiveHelper());
    gh.lazySingleton<_i1069.HTTPClient>(() => _i1069.DioClient());
    gh.factory<_i350.HomeRemoteDataSource>(
      () => _i350.HomeRemoteDataSource(httpClient: gh<_i1069.HTTPClient>()),
    );
    gh.factory<_i492.AboutUsRemoteDataSource>(
      () => _i492.AboutUsRemoteDataSource(httpClient: gh<_i1069.HTTPClient>()),
    );
    gh.factory<_i0.HomeRepository>(
      () => _i758.HomeRepositoryImp(
        remoteDataSource: gh<_i350.HomeRemoteDataSource>(),
      ),
    );
    gh.factory<_i139.GetPricesUsecase>(
      () => _i139.GetPricesUsecase(homeRepository: gh<_i0.HomeRepository>()),
    );
    gh.factory<_i1024.GetNewsUsecase>(
      () => _i1024.GetNewsUsecase(homeRepository: gh<_i0.HomeRepository>()),
    );
    gh.factory<_i752.AboutUsRepository>(
      () => _i822.AboutUsRepositoryImp(
        remoteDataSource: gh<_i492.AboutUsRemoteDataSource>(),
      ),
    );
    gh.factory<_i73.AboutUsUsecase>(
      () =>
          _i73.AboutUsUsecase(aboutUsRepository: gh<_i752.AboutUsRepository>()),
    );
    gh.factory<_i202.HomeBloc>(
      () => _i202.HomeBloc(
        getPricesUsecase: gh<_i139.GetPricesUsecase>(),
        getNewsUsecase: gh<_i1024.GetNewsUsecase>(),
        aboutUsUsecase: gh<_i73.AboutUsUsecase>(),
      ),
    );
    return this;
  }
}
