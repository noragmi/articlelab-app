import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'routers.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:articlelab1/features/auth/presentation/pages/auth_feature_screen.dart';
import 'package:articlelab1/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:articlelab1/features/home/presentation/pages/home_feature_screen.dart';
import 'package:articlelab1/features/home/presentation/cubit/home_cubit.dart';
import 'package:articlelab1/features/add_article/presentation/pages/add_article_feature_screen.dart';
import 'package:articlelab1/features/add_article/presentation/cubit/add_article_cubit.dart';
import 'package:articlelab1/features/article_details/presentation/pages/article_details_feature_screen.dart';
import 'package:articlelab1/features/article_details/presentation/cubit/article_details_cubit.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) {
          Future.microtask(() {
            context.go(Routes.auth);
          });
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }, // SplashScreen
      ),

      GoRoute(
        path: Routes.auth,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthCubit(GetIt.I.get()),
          child: AuthFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.home,
        builder: (context, state) => BlocProvider(
          create: (context) => HomeCubit(GetIt.I.get()),
          child: const HomeFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.addArticle,
        builder: (context, state) => BlocProvider(
          create: (context) => AddArticleCubit(GetIt.I.get()),
          child: AddArticleFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.articleDetails,
        builder: (context, state) => BlocProvider(
          create: (context) => ArticleDetailsCubit(GetIt.I.get()),
          child: const ArticleDetailsFeatureScreen(),
        ),
      ),
    ],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
