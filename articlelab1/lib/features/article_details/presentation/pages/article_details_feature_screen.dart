import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:articlelab1/features/home/domain/entities/home_entity.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleDetailsFeatureScreen extends StatelessWidget {
  const ArticleDetailsFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final article = GoRouterState.of(context).extra as HomeEntity;

    return Scaffold(
      appBar: AppBar(title: const Text("Article Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(article.title, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            Text(article.link),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final uri = Uri.parse(article.link);
                await launchUrl(uri);
              },
              child: const Text("Open Article"),
            ),
          ],
        ),
      ),
    );
  }
}
