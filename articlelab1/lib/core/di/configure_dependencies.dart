import 'package:get_it/get_it.dart';
import 'package:articlelab1/core/di/configure_dependencies.config.dart';
import 'package:injectable/injectable.dart';
import 'package:articlelab1/features/auth/di/auth_di.dart';
import 'package:articlelab1/features/home/di/home_di.dart';
import 'package:articlelab1/features/add_article/di/add_article_di.dart';
import 'package:articlelab1/features/article_details/di/article_details_di.dart';

@InjectableInit(
  initializerName: 'init', 
  preferRelativeImports: true,
  asExtension: true, 
  generateForDir: ['lib/core'],
)

Future<void> configureDependencies() async {
  final getIt = GetIt.instance;
  getIt.init();
    configureAuth(getIt);
    configureHome(getIt);
    configureAddArticle(getIt);
    configureArticleDetails(getIt);
}
