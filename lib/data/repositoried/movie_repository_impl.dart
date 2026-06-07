import 'package:dio/dio.dart';
import 'package:movie_demo_app/core/dio_err_extension.dart';
import 'package:movie_demo_app/core/exceptions.dart';
import 'package:movie_demo_app/data/datasources/movie_remote_data_source.dart';
import 'package:movie_demo_app/domain/entities/movie.dart';
import 'package:movie_demo_app/domain/repositories/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Movie>> getMoviesList() async {
    try {
      final response = await remoteDataSource.getMoviesList();
      return response.movies;
    } on DioException catch (e) {
      throw AppException(e.errorMessage);
    }
  }

  @override
  Future<Movie> getMovieDetail(String id) async {
    try {
      final response = await remoteDataSource.getMoviesList();
      final match = response.movies.firstWhere(
        (movie) => movie.id == id,
        orElse: () => throw AppException('Movie not found'),
      );
      return match;
    } on DioException catch (e) {
      throw AppException(e.errorMessage);
    }
  }
}
