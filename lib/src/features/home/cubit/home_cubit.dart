import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newapp/src/core/models/NewMolde.dart';
import 'package:newapp/src/core/service/ApiService.dart';
import 'package:newapp/src/features/home/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeLoadingState()) {
    getAppleNews();
  }
  List<Article> _list = [];
  Future<void> getAppleNews() async {
    try {
      emit(HomeLoadingState());
      final data = await ApiService.getAppleNews();
     
      emit(HomeLoadedState(newsModel: data, index: 0, data: _list,));
    } catch (e) {
      
      emit(HomeErrorState(errorText: e.toString()));
    }
  }

  Future<void> getTeslaNews() async {
    try {
      emit(HomeLoadingState());
      final data = await ApiService.getTeslaNews();
    
      emit(HomeLoadedState(newsModel: data, index: 1, data: _list,));
    } catch (e) {
     
      emit(HomeErrorState(errorText: e.toString()));
    }
  }

  Future<void> getTopeNew() async {
    try {
      emit(HomeLoadingState());
      final data = await ApiService.getTopHeadlinesNews();
    
      emit(HomeLoadedState(newsModel: data, index: 2, data: _list,));
    } catch (e) {
   
      emit(HomeErrorState(errorText: e.toString()));
    }
  }

  void tapIndex(int index) {
    if (index == 0) {
      getAppleNews();
    } else if (index == 1) {
      getTeslaNews();
    } else {
      getTopeNew();
    }
  }
  void toggleBookmark(Article article) {
    if (_list.contains(article)) {
      _list.remove(article);
    } else {
      _list.add(article);
    }

    if (state is HomeLoadedState) {
      final current = state as HomeLoadedState;

      emit(HomeLoadedState(
        newsModel: current.newsModel,
        index: current.index,
        data: _list,
      ));
    }
  }

  bool isBookmarked(Article article) {
    return _list.contains(article);
  }
}