
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_demo_app/di/providers.dart';
import 'package:movie_demo_app/domain/entities/movie.dart';

final movieDetailProvider = FutureProvider.family<Movie, String>((ref, id) {
  return ref.watch(getMovieByIdProvider).call(id);
});
