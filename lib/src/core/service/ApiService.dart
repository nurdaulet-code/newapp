import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:newapp/src/core/models/NewMolde.dart';

class ApiService {
  static final Dio dio = Dio();
  static const String apiKey = '0590a514ed364c9bba00d78ecce5f7c7';
  static const String appleNewsUrl =
      'https://newsapi.org/v2/everything?q=apple&from=2026-04-28&to=2026-04-28&sortBy=popularity&apiKey=$apiKey';
  static const String teslaNewsUrl =
      'https://newsapi.org/v2/everything?q=tesla&from=2026-04-28&sortBy=publishedAt&apiKey=$apiKey';
  static const String topNewsUrl =
      'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=$apiKey';

  static Future<NewModel> getAppleNews() async {
    try {
      final response = await dio.get(appleNewsUrl);
      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return NewModel.fromJson(response.data);
      } else {
        throw DioException(requestOptions: response.requestOptions);
      }
    } on DioException catch (e) {
      throw DioException(requestOptions: e.requestOptions);
    } on SocketException catch (_) {
      throw SocketException('No internet');
    } on TimeoutException catch (_) {
      throw TimeoutException('Your time is up');
    } on FormatException catch (_) {
      throw FormatException('try again');
    } catch (e) {
      throw Exception('$e error');
    }
  }

  static Future<NewModel> getTeslaNews() async {
    try {
      final response = await dio.get(teslaNewsUrl);
      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return NewModel.fromJson(response.data);
      } else {
        throw DioException(requestOptions: response.requestOptions);
      }
    } on DioException catch (e) {
      throw DioException(requestOptions: e.requestOptions);
    } on SocketException catch (_) {
      throw SocketException('No internet');
    } on TimeoutException catch (_) {
      throw TimeoutException('Your time is up');
    } on FormatException catch (_) {
      throw FormatException('try again');
    } catch (e) {
      throw Exception('$e error');
    }
  }

 static Future<NewModel> getTopHeadlinesNews() async {
    try {
      final response = await dio.get(topNewsUrl);
      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return NewModel.fromJson(response.data);
      } else {
        throw DioException(requestOptions: response.requestOptions);
      }
    } on DioException catch (e) {
      throw DioException(requestOptions: e.requestOptions);
    } on SocketException catch (_) {
      throw SocketException('No internet');
    } on TimeoutException catch (_) {
      throw TimeoutException('Your time is up');
    } on FormatException catch (_) {
      throw FormatException(' try again');
    } catch (e) {
      throw Exception('$e error');
    }
  }
}