class CombinedCreditEntity {
  final int? id;
  final List<CastCrewEntity>? castEntity;
  final List<CastCrewEntity>? crewEntity;

  CombinedCreditEntity({
    this.id = -1,
    this.castEntity = const [],
    this.crewEntity = const []
  });
}

class CastCrewEntity {
  final bool? adult;
  final String? backdropPath;
  final List<int>? genreId;
  final int? id;
  final String? originalLanguage;
  final String?originalTitle;
  final String? overview;
  final double? popularity;
  final String? posterPath;
  final String? releaseDate;
  final String? title;
  final bool? softcore;
  final bool? video;
  final double? voteAverage;
  final int? voteCount;
  final String? character;
  final String? creditId;
  final int? order;
  final String? mediaType;

  CastCrewEntity({
    this.adult = false,
    this.backdropPath = '',
    this.genreId = const [],
    this.id = -1,
    this.originalLanguage = '',
    this.originalTitle = '',
    this.overview = '',
    this.popularity = 0.0,
    this.posterPath = '',
    this.releaseDate = '',
    this.title = '',
    this.softcore = false,
    this.video = false,
    this.voteAverage = 0.0,
    this.voteCount = -1,
    this.character = '',
    this.creditId = '',
    this.order = -1,
    this.mediaType = ''
  });
}