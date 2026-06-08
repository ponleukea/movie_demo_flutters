import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_demo_app/const/string_const.dart';
import 'package:movie_demo_app/core/network/app_interceptor.dart';
import 'package:movie_demo_app/data/datasources/movie_remote_data_source.dart';
import 'package:movie_demo_app/data/repositoried/movie_repository_impl.dart';
import 'package:movie_demo_app/domain/repositories/movie_repository.dart';
import 'package:movie_demo_app/domain/usecases/get_movie_by_id.dart';
import 'package:movie_demo_app/domain/usecases/get_movie_list.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  dio.options.baseUrl = StringConst.baseUrl;
  dio.options.connectTimeout = const Duration(seconds: 30);
  dio.options.receiveTimeout = const Duration(seconds: 30);
  dio.options.headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  dio.interceptors.add(AppInterceptor());
  dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  ref.onDispose(() {
    dio.close();
  });
  return dio;
});

final movieRemoteDataSourceProvider = Provider<MovieRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return MovieRemoteDataSourceImpl(dio);
});

final movieRepositoryProvider = Provider<MovieRepository>((ref) {
  final remoteDataSource = ref.watch(movieRemoteDataSourceProvider);
  return MovieRepositoryImpl(remoteDataSource);
});

final getMovieListProvider = Provider((ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetMovieList(repository);
});

final getMovieByIdProvider = Provider((ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetMovieById(repository);
});
