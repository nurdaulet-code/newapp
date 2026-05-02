import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newapp/src/core/color/Appcolors.dart';
import 'package:newapp/src/features/home/cubit/home_cubit.dart';
import 'package:newapp/src/features/home/cubit/home_state.dart';
import 'package:newapp/src/features/home/screen/HomeDetailScreen.dart';
import 'package:newapp/src/features/home/widgets/LogoWidget.dart';

class HomeScreens extends StatelessWidget {
  const HomeScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 30),
            Logowidget(),
             SizedBox(height: 20),
            SizedBox(
              height: 50,
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  int selectedIndex = 0;
                  if (state is HomeLoadedState) {
                    selectedIndex = state.index;
                  }
                  return Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _tabButton(context, "Apple", 0, selectedIndex),
                        _tabButton(context, "Tesla", 1, selectedIndex),
                        _tabButton(context, "Top", 2, selectedIndex),
                      ],
                    ),
                  );
                },
              ),
            ),
             SizedBox(height: 10),
            Expanded(
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state is HomeLoadingState) {
                    return  Center(child: CircularProgressIndicator());
                  }

                  if (state is HomeErrorState) {
                    return Center(child: Text(state.errorText));
                  }

                  if (state is HomeLoadedState) {
                    final articles = state.newsModel.articles;

                    return ListView.builder(
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        final article = articles[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    HomeDetailScreen(article: article),
                              ),
                            );
                          },
                          child: Container(
                            margin:  EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            padding:  EdgeInsets.all(10),
                            height: 120,
                            decoration: BoxDecoration(
                              color: Appcolors.grey.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    article.urlToImage ?? '',
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) {
                                      return Container(
                                        width: 100,
                                        height: 100,
                                        color: Appcolors.grey,
                                        child:  Icon(Icons.image),
                                      );
                                    },
                                  ),
                                ),
                                 SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        article.title ?? "No title",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style:  TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        article.author ?? "Unknown",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:  TextStyle(
                                            color: Appcolors.grey),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }

                  return  SizedBox();
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _tabButton(
      BuildContext context, String text, int index, int selectedIndex) {
    final isSelected = index == selectedIndex;

    return GestureDetector(
      onTap: () {
        context.read<HomeCubit>().tapIndex(index);
      },
      child: Container(
        padding:
             EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Appcolors.grey,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Appcolors.white : Appcolors.black,
          ),
        ),
      ),
    );
  }
}