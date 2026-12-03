import 'package:freezed_annotation/freezed_annotation.dart';
part 'combine_credit_model.freezed.dart';
part 'combine_credit_model.g.dart';

@freezed
sealed class CombineCreditModel with _$CombineCreditModel {
  const factory CombineCreditModel({
    int? id,
    List<CastCrewCredit>? cast,
    List<CastCrewCredit>? crew
  }) = _CombineCreditModel;

  factory CombineCreditModel.fromJson(Map<String, dynamic> json) => _$CombineCreditModelFromJson(json); 
}

@freezed
sealed class CastCrewCredit with _$CastCrewCredit {
  const factory CastCrewCredit({
    bool? adult,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    @JsonKey(name: 'genre_ids') List<int>? genreId,
    int? id,
    String? title,
    @JsonKey(name: 'original_language') String? originalLanguage,
    @JsonKey(name: 'original_title') String? originalTitle,
    @JsonKey(name: 'original_name') String? originalName,
    String? overview,
    double? popularity,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'release_date') String? releaseDate,
    @JsonKey(name: 'first_air_date') String? firstAirDate,
    bool? softcore,
    bool? video,
    @JsonKey(name: 'vote_average') double? voteAverage,
    @JsonKey(name: 'vote_count') int? voteCount,
    String? character,
    @JsonKey(name: 'credit_id') String? creditId,
    int? order,
    @JsonKey(name: 'media_type') String? mediaType,
    @JsonKey(name: 'first_credit_air_date') String? firstCreditAirDate,
    @JsonKey(name: 'episode_count') int? episodeCount,
    String? department
  }) = _CastCrewCredit;

  factory CastCrewCredit.fromJson(Map<String, dynamic> json) => _$CastCrewCreditFromJson(json);
}

