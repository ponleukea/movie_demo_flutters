

import 'package:flutter/material.dart';
import 'package:movie_demo_app/domain/entities/movie.dart';

class MovieListItem extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;

  const MovieListItem({
    super.key,
    required this.movie,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final shortYear = movie.releaseYear.length >= 2
        ? movie.releaseYear.substring(movie.releaseYear.length - 2)
        : movie.releaseYear;

    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: colors.primaryContainer,
          child: Text(
            shortYear,
            style: TextStyle(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          movie.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text('Released ${movie.releaseYear}'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
