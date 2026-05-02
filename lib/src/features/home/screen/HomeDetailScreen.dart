import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:newapp/src/core/color/Appcolors.dart';
import 'package:newapp/src/core/models/NewMolde.dart';
import 'package:newapp/src/features/home/cubit/home_cubit.dart';

class HomeDetailScreen extends StatelessWidget {
  final Article article;

  const HomeDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();

    return Scaffold(
      backgroundColor: Appcolors.white,
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                  article.urlToImage ?? '',
                  height: 260,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: CircleAvatar(
                    backgroundColor: Appcolors.grey.withOpacity(0.7),
                    child: IconButton(
                      icon: Icon(Icons.arrow_back),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Appcolors.grey.withOpacity(0.7),
                        child: IconButton(
                          icon: Icon(
                            cubit.isBookmarked(article)
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                          ),
                          onPressed: () {
                            cubit.toggleBookmark(article);
                          },
                        ),
                      ),
                      SizedBox(width: 8),
                      CircleAvatar(
                        backgroundColor: Appcolors.grey.withOpacity(0.7),
                        child: IconButton(
                          icon: Icon(Icons.share),
                          onPressed: () {
                            Share.share(
                              '${article.title ?? ''}\n\n${article.description ?? ''}',
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(16),
                children: [
                  Text(
                    article.title ?? "No Title",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        child: Icon(Icons.person),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          article.author ?? "Unknown",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        article.publishedAt != null
                            ? "${article.publishedAt!.hour}:${article.publishedAt!.minute}"
                            : "Unknown",
                        style: TextStyle(
                          color: Appcolors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    article.description ?? "",
                    style: TextStyle(
                      fontSize: 16,
                      color: Appcolors.black.withOpacity(0.7),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    article.content ?? "",
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}