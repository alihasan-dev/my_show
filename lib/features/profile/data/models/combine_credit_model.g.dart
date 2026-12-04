// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'combine_credit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CombineCreditModel _$CombineCreditModelFromJson(Map<String, dynamic> json) =>
    _CombineCreditModel(
      id: (json['id'] as num?)?.toInt(),
      cast: (json['cast'] as List<dynamic>?)
          ?.map((e) => CastCrewCredit.fromJson(e as Map<String, dynamic>))
          .toList(),
      crew: (json['crew'] as List<dynamic>?)
          ?.map((e) => CastCrewCredit.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CombineCreditModelToJson(_CombineCreditModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cast': instance.cast,
      'crew': instance.crew,
    };

_CastCrewCredit _$CastCrewCreditFromJson(Map<String, dynamic> json) =>
    _CastCrewCredit(
      adult: json['adult'] as bool?,
      backdropPath: json['backdrop_path'] as String?,
      genreId: (json['genre_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      originalLanguage: json['original_language'] as String?,
      originalTitle: json['original_title'] as String?,
      originalName: json['original_name'] as String?,
      overview: json['overview'] as String?,
      popularity: (json['popularity'] as num?)?.toDouble(),
      posterPath: json['poster_path'] as String?,
      releaseDate: json['release_date'] as String?,
      firstAirDate: json['first_air_date'] as String?,
      softcore: json['softcore'] as bool?,
      video: json['video'] as bool?,
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      voteCount: (json['vote_count'] as num?)?.toInt(),
      character: json['character'] as String?,
      creditId: json['credit_id'] as String?,
      order: (json['order'] as num?)?.toInt(),
      mediaType: json['media_type'] as String?,
      firstCreditAirDate: json['first_credit_air_date'] as String?,
      episodeCount: (json['episode_count'] as num?)?.toInt(),
      department: json['department'] as String?,
    );

Map<String, dynamic> _$CastCrewCreditToJson(_CastCrewCredit instance) =>
    <String, dynamic>{
      'adult': instance.adult,
      'backdrop_path': instance.backdropPath,
      'genre_ids': instance.genreId,
      'id': instance.id,
      'title': instance.title,
      'original_language': instance.originalLanguage,
      'original_title': instance.originalTitle,
      'original_name': instance.originalName,
      'overview': instance.overview,
      'popularity': instance.popularity,
      'poster_path': instance.posterPath,
      'release_date': instance.releaseDate,
      'first_air_date': instance.firstAirDate,
      'softcore': instance.softcore,
      'video': instance.video,
      'vote_average': instance.voteAverage,
      'vote_count': instance.voteCount,
      'character': instance.character,
      'credit_id': instance.creditId,
      'order': instance.order,
      'media_type': instance.mediaType,
      'first_credit_air_date': instance.firstCreditAirDate,
      'episode_count': instance.episodeCount,
      'department': instance.department,
    };
