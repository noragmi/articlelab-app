import 'package:articlelab1/features/add_article/presentation/cubit/add_article_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:articlelab1/features/add_article/presentation/cubit/add_article_cubit.dart';

class AddArticleFeatureScreen extends StatelessWidget {
  AddArticleFeatureScreen({super.key});

  final titleController = TextEditingController();
  final linkController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddArticleCubit>();

    return BlocListener<AddArticleCubit, AddArticleState>(
      listener: (context, state) {
        if (state is AddArticleSuccessState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Article added successfully")));
        }
        if (state is AddArticleErrorState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('AddArticle Feature Screen')),

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: "Article Title",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: linkController,
                decoration: InputDecoration(
                  labelText: "Article Link",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  cubit.getAddArticleMethod(
                    title: titleController.text,
                    link: linkController.text,
                  );
                },
                child: Text("Add Article"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
