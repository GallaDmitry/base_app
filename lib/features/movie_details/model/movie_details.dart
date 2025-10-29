import 'package:equatable/equatable.dart';

class MovieDetails extends Equatable {
  final int id;
  final String? title;
  final String? overview;
  final DateTime? releaseDate;
  final double? rating;
  final String? backdropPath;
  final String? posterPath;

  const MovieDetails({
    required this.id,
    this.title,
    this.overview,
    this.releaseDate,
    this.rating,
    this.backdropPath,
    this.posterPath,
  });

  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    return MovieDetails(
      id: json['id'] as int,
      title: json['title'] as String?,
      overview: json['overview'] as String?,
      releaseDate: json['release_date'] != null
          ? DateTime.tryParse(json['release_date'] as String)
          : null,
      rating: (json['vote_average'] as num?)?.toDouble(),
      backdropPath: json['backdrop_path'] as String?,
      posterPath: json['poster_path'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'release_date': releaseDate?.toIso8601String(),
      'vote_average': rating,
      'backdrop_path': backdropPath,
      'poster_path': posterPath,
    };
  }

  @override
  List<Object?> get props => [id, title, overview, releaseDate, rating, backdropPath, posterPath];
}