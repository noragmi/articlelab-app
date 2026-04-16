import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'add_article_di.config.dart'; 

@InjectableInit(
  initializerName: 'initAddArticle',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/add_article'],
)
void configureAddArticle(GetIt getIt) {
  getIt.initAddArticle();
}
