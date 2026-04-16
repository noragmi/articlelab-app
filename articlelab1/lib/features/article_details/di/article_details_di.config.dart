// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:articlelab1/core/services/local_keys_service.dart' as _i1059;
import 'package:articlelab1/features/article_details/data/datasources/article_details_remote_data_source.dart'
    as _i397;
import 'package:articlelab1/features/article_details/data/repositories/article_details_repository_data.dart'
    as _i377;
import 'package:articlelab1/features/article_details/domain/repositories/article_details_repository_domain.dart'
    as _i546;
import 'package:articlelab1/features/article_details/domain/use_cases/article_details_use_case.dart'
    as _i882;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initArticleDetails({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i397.BaseArticleDetailsRemoteDataSource>(
      () => _i397.ArticleDetailsRemoteDataSource(
        gh<_i1059.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i546.ArticleDetailsRepositoryDomain>(
      () => _i377.ArticleDetailsRepositoryData(
        gh<_i397.BaseArticleDetailsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i882.ArticleDetailsUseCase>(
      () => _i882.ArticleDetailsUseCase(
        gh<_i546.ArticleDetailsRepositoryDomain>(),
      ),
    );
    return this;
  }
}
