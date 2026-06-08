import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:movie_demo_app/core/api_end_poit.dart';
import 'package:movie_demo_app/data/models/movie_response_model.dart';

abstract class MovieRemoteDataSource {
  Future<MovieResponseModel> getMoviesList();
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final Dio dio;
  MovieRemoteDataSourceImpl(this.dio);

  @override
  Future<MovieResponseModel> getMoviesList() async {
    final response = await dio.get<dynamic>(ApiEndPoit.instance.moviesList);
    final data = response.data is String
        ? jsonDecode(response.data as String)
        : response.data;

    return MovieResponseModel.fromJson(data as Map<String, dynamic>);
  }
}
