import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:articlelab1/core/navigation/routers.dart';
import 'package:articlelab1/features/home/presentation/cubit/home_cubit.dart';
import 'package:articlelab1/features/home/presentation/cubit/home_state.dart';

class HomeFeatureScreen extends StatelessWidget {
  const HomeFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<HomeCubit>().getHomeMethod();

    return Scaffold(
      appBar: AppBar(title: const Text('Home Feature Screen')),

      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeSuccessState) {
            final articles = state.articles;

            return ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];

                return ListTile(
                  title: Text(article.title),
                  subtitle: Text(article.link),

                  onTap: () {
                    context.go(Routes.articleDetails, extra: article);
                  },
                );
              },
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
