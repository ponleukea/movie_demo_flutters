import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_demo_app/core/exceptions.dart';
import 'package:movie_demo_app/domain/entities/movie.dart';
import 'package:movie_demo_app/presentation/home/providers/movie_detail_provider.dart';
import 'package:movie_demo_app/presentation/widgets/detail_row_item.dart';

class MovieDetail extends ConsumerWidget {
  final String movieId;

  const MovieDetail({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movieDetail = ref.watch(movieDetailProvider(movieId));

    return Scaffold(
      appBar: AppBar(title: Text('Details')),
      body: movieDetail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              error is AppException ? error.message : 'Something went wrong',
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ),
        data: (movie) => _MovieDetailContent(movie: movie),
      ),
    );
  }
}

class _MovieDetailContent extends StatelessWidget {
  final Movie movie;

  const _MovieDetailContent({required this.movie});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: colors.primaryContainer,
              child: Text(
                movie.releaseYear,
                style: textTheme.titleLarge?.copyWith(
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              movie.title,
              style: textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const Divider(height: 48),
          DetailRowItem(label: 'ID', value: movie.id),
          DetailRowItem(label: 'Title', value: movie.title),
          DetailRowItem(label: 'Release Year', value: movie.releaseYear),
        ],
      ),
    );
  }
}
