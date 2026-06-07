import 'package:movie_demo_app/domain/entities/movie.dart';
import 'package:movie_demo_app/domain/repositories/movie_repository.dart';

class GetMovieList {
  final MovieRepository repository;
  GetMovieList(this.repository);

  Future<List<Movie>> call() async {
    return await repository.getMoviesList();
  }
}
