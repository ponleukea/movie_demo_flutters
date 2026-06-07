

import 'package:movie_demo_app/domain/entities/movie.dart';

abstract class MovieRepository {
  Future<List<Movie>> getMoviesList();
  Future<Movie> getMovieDetail(String id);
}