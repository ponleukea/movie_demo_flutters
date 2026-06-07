import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_demo_app/di/providers.dart';
import 'package:movie_demo_app/domain/entities/movie.dart';

class MovieListNotifier extends AsyncNotifier<List<Movie>> {
  @override
  Future<List<Movie>> build() async {
    return ref.watch(getMovieListProvider).call();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.watch(getMovieListProvider).call(),
    );
  }
}

final movieListProvider = AsyncNotifierProvider<MovieListNotifier, List<Movie>>(
  MovieListNotifier.new,
);
