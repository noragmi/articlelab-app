// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:articlelab1/core/services/local_keys_service.dart' as _i1059;
import 'package:articlelab1/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i919;
import 'package:articlelab1/features/auth/data/repositories/auth_repository_data.dart'
    as _i547;
import 'package:articlelab1/features/auth/domain/repositories/auth_repository_domain.dart'
    as _i856;
import 'package:articlelab1/features/auth/domain/use_cases/auth_use_case.dart'
    as _i384;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initAuth({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i919.BaseAuthRemoteDataSource>(
      () => _i919.AuthRemoteDataSource(
        gh<_i1059.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i856.AuthRepositoryDomain>(
      () => _i547.AuthRepositoryData(gh<_i919.BaseAuthRemoteDataSource>()),
    );
    gh.lazySingleton<_i384.AuthUseCase>(
      () => _i384.AuthUseCase(gh<_i856.AuthRepositoryDomain>()),
    );
    return this;
  }
}
