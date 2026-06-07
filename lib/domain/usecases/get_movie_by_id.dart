

import 'package:movie_demo_app/domain/entities/movie.dart';
import 'package:movie_demo_app/domain/repositories/movie_repository.dart';

class GetMovieById {
  final MovieRepository repository;
  GetMovieById(this.repository);
  
  Future<Movie> call(String id) async {
    return await repository.getMovieDetail(id);
  }
}