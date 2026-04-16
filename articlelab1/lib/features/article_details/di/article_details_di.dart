import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'article_details_di.config.dart'; 

@InjectableInit(
  initializerName: 'initArticleDetails',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/article_details'],
)
void configureArticleDetails(GetIt getIt) {
  getIt.initArticleDetails();
}
