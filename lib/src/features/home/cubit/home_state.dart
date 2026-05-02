import 'package:newapp/src/core/models/NewMolde.dart';


abstract class HomeState {
  static bool isPassword = false;
  int newsIndex = 0;
}

class HomeLoadingState extends HomeState {}

class HomeErrorState extends HomeState {
  final String errorText;
  HomeErrorState({
    required this.errorText,
  });
}

class HomeLoadedState extends HomeState {
  final NewModel newsModel;
  final int index;
  final List<Article> data;
  HomeLoadedState({required this.newsModel,  required this.index, required this.data,});
}