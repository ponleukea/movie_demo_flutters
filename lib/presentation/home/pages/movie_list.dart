import 'package:flutter/material.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_demo_app/l10n/app_locale.dart';
import 'package:movie_demo_app/presentation/widgets/error_view.dart';
import 'package:movie_demo_app/presentation/widgets/movie_item_list.dart';


import '../../../core/exceptions.dart';
import '../providers/movie_list_provider.dart';


/// Movie list screen. It watches `movieListProvider`, rendering loading / error / list.
class MovieList extends ConsumerWidget {
  const MovieList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviesList = ref.watch(movieListProvider);

    return Scaffold(
      appBar: AppBar(title:  Text(AppLocale.movieList.getString(context))),
      body: moviesList.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(
          message: error is AppException
              ? error.message
              : 'Something went wrong',
          onRetry: () => ref.read(movieListProvider.notifier).refresh(),
        ),
        data: (movies) => ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: movies.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final movie = movies[index];
            return MovieListItem(
              movie: movie,
              onTap: () => context.push('/movie/${movie.id}'),
            );
          },
        ),
      ),
    );
  }
}

