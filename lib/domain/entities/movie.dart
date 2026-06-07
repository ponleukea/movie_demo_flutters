
import 'package:equatable/equatable.dart';

class Movie extends Equatable{
  final String id;
  final String title;
  final String releaseYear;

  const Movie({
    required this.id,
    required this.title,
    required this.releaseYear,
  });
  
  @override
  // TODO: implement props
  List<Object?> get props => [id, title, releaseYear];

  
}


