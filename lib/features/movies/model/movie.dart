import 'package:equatable/equatable.dart';

//Secondo me per megliorare l'esperienza di gestione tutte le modelli
// posso utilizzare le convertersioni auto-generate (es. Swagger)
class Movie extends Equatable {
  final int id;
  final String? title;
  final double? voteAverage;
  final String? posterPath;

  const Movie({
    required this.id,
     this.title,
     this.voteAverage,
     this.posterPath,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'],
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      posterPath: json['poster_path'],
    );
  }

  @override
  List<Object?> get props => [id, title, voteAverage, posterPath];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'vote_average': voteAverage,
      'poster_path': posterPath,
    };
  }
}