import 'package:movie_demo_app/data/models/movie_model.dart';

class MovieResponseModel {
  final String? title;
  final String? description;
  final List<MovieModel> movies;

  const MovieResponseModel({
    this.title,
    this.description,
    required this.movies,
  });

  factory MovieResponseModel.fromJson(Map<String, dynamic> json) {
    final moviesJson = json['movies'] as List<dynamic>? ?? <dynamic>[];
    return MovieResponseModel(
      title: json['title'] as String?,
      description: json['description'] as String?,
      movies: moviesJson
          .map((e) => MovieModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
