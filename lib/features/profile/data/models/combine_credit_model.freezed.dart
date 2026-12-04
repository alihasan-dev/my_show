// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'combine_credit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CombineCreditModel {

 int? get id; List<CastCrewCredit>? get cast; List<CastCrewCredit>? get crew;
/// Create a copy of CombineCreditModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CombineCreditModelCopyWith<CombineCreditModel> get copyWith => _$CombineCreditModelCopyWithImpl<CombineCreditModel>(this as CombineCreditModel, _$identity);

  /// Serializes this CombineCreditModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CombineCreditModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CombineCreditModel&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.cast, _this.cast)&&const DeepCollectionEquality().equals(other.crew, _this.crew));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CombineCreditModel;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.cast),const DeepCollectionEquality().hash(_this.crew));
}

@override
String toString() {
  final _this = this as CombineCreditModel;
  return 'CombineCreditModel(id: ${_this.id}, cast: ${_this.cast}, crew: ${_this.crew})';
}


}

/// @nodoc
abstract mixin class $CombineCreditModelCopyWith<$Res>  {
  factory $CombineCreditModelCopyWith(CombineCreditModel value, $Res Function(CombineCreditModel) _then) = _$CombineCreditModelCopyWithImpl;
@useResult
$Res call({
 int? id, List<CastCrewCredit>? cast, List<CastCrewCredit>? crew
});




}
/// @nodoc
class _$CombineCreditModelCopyWithImpl<$Res>
    implements $CombineCreditModelCopyWith<$Res> {
  _$CombineCreditModelCopyWithImpl(this._self, this._then);

  final CombineCreditModel _self;
  final $Res Function(CombineCreditModel) _then;

/// Create a copy of CombineCreditModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? cast = freezed,Object? crew = freezed,}) {
  return _then(CombineCreditModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,cast: freezed == cast ? _self.cast : cast // ignore: cast_nullable_to_non_nullable
as List<CastCrewCredit>?,crew: freezed == crew ? _self.crew : crew // ignore: cast_nullable_to_non_nullable
as List<CastCrewCredit>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CombineCreditModel].
extension CombineCreditModelPatterns on CombineCreditModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CombineCreditModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CombineCreditModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CombineCreditModel value)  $default,){
final _that = this;
switch (_that) {
case _CombineCreditModel():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CombineCreditModel value)?  $default,){
final _that = this;
switch (_that) {
case _CombineCreditModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  List<CastCrewCredit>? cast,  List<CastCrewCredit>? crew)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CombineCreditModel() when $default != null:
return $default(_that.id,_that.cast,_that.crew);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  List<CastCrewCredit>? cast,  List<CastCrewCredit>? crew)  $default,) {final _that = this;
switch (_that) {
case _CombineCreditModel():
return $default(_that.id,_that.cast,_that.crew);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  List<CastCrewCredit>? cast,  List<CastCrewCredit>? crew)?  $default,) {final _that = this;
switch (_that) {
case _CombineCreditModel() when $default != null:
return $default(_that.id,_that.cast,_that.crew);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CombineCreditModel implements CombineCreditModel {
  const _CombineCreditModel({this.id,  List<CastCrewCredit>? cast,  List<CastCrewCredit>? crew}): _cast = cast,_crew = crew;
  factory _CombineCreditModel.fromJson(Map<String, dynamic> json) => _$CombineCreditModelFromJson(json);

@override final  int? id;
 final  List<CastCrewCredit>? _cast;
@override List<CastCrewCredit>? get cast {
  final value = _cast;
  if (value == null) return null;
  if (_cast is EqualUnmodifiableListView) return _cast;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<CastCrewCredit>? _crew;
@override List<CastCrewCredit>? get crew {
  final value = _crew;
  if (value == null) return null;
  if (_crew is EqualUnmodifiableListView) return _crew;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CombineCreditModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CombineCreditModelCopyWith<_CombineCreditModel> get copyWith => __$CombineCreditModelCopyWithImpl<_CombineCreditModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CombineCreditModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CombineCreditModel&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.cast, _cast)&&const DeepCollectionEquality().equals(other.crew, _crew));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_cast),const DeepCollectionEquality().hash(_crew));
}

@override
String toString() {
    return 'CombineCreditModel(id: $id, cast: $cast, crew: $crew)';
}


}

/// @nodoc
abstract mixin class _$CombineCreditModelCopyWith<$Res> implements $CombineCreditModelCopyWith<$Res> {
  factory _$CombineCreditModelCopyWith(_CombineCreditModel value, $Res Function(_CombineCreditModel) _then) = __$CombineCreditModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, List<CastCrewCredit>? cast, List<CastCrewCredit>? crew
});




}
/// @nodoc
class __$CombineCreditModelCopyWithImpl<$Res>
    implements _$CombineCreditModelCopyWith<$Res> {
  __$CombineCreditModelCopyWithImpl(this._self, this._then);

  final _CombineCreditModel _self;
  final $Res Function(_CombineCreditModel) _then;

/// Create a copy of CombineCreditModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? cast = freezed,Object? crew = freezed,}) {
  return _then(_CombineCreditModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,cast: freezed == cast ? _self._cast : cast // ignore: cast_nullable_to_non_nullable
as List<CastCrewCredit>?,crew: freezed == crew ? _self._crew : crew // ignore: cast_nullable_to_non_nullable
as List<CastCrewCredit>?,
  ));
}


}


/// @nodoc
mixin _$CastCrewCredit {

 bool? get adult;@JsonKey(name: 'backdrop_path') String? get backdropPath;@JsonKey(name: 'genre_ids') List<int>? get genreId; int? get id; String? get title;@JsonKey(name: 'original_language') String? get originalLanguage;@JsonKey(name: 'original_title') String? get originalTitle;@JsonKey(name: 'original_name') String? get originalName; String? get overview; double? get popularity;@JsonKey(name: 'poster_path') String? get posterPath;@JsonKey(name: 'release_date') String? get releaseDate;@JsonKey(name: 'first_air_date') String? get firstAirDate; bool? get softcore; bool? get video;@JsonKey(name: 'vote_average') double? get voteAverage;@JsonKey(name: 'vote_count') int? get voteCount; String? get character;@JsonKey(name: 'credit_id') String? get creditId; int? get order;@JsonKey(name: 'media_type') String? get mediaType;@JsonKey(name: 'first_credit_air_date') String? get firstCreditAirDate;@JsonKey(name: 'episode_count') int? get episodeCount; String? get department;
/// Create a copy of CastCrewCredit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CastCrewCreditCopyWith<CastCrewCredit> get copyWith => _$CastCrewCreditCopyWithImpl<CastCrewCredit>(this as CastCrewCredit, _$identity);

  /// Serializes this CastCrewCredit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CastCrewCredit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CastCrewCredit&&(identical(other.adult, _this.adult) || other.adult == _this.adult)&&(identical(other.backdropPath, _this.backdropPath) || other.backdropPath == _this.backdropPath)&&const DeepCollectionEquality().equals(other.genreId, _this.genreId)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.originalLanguage, _this.originalLanguage) || other.originalLanguage == _this.originalLanguage)&&(identical(other.originalTitle, _this.originalTitle) || other.originalTitle == _this.originalTitle)&&(identical(other.originalName, _this.originalName) || other.originalName == _this.originalName)&&(identical(other.overview, _this.overview) || other.overview == _this.overview)&&(identical(other.popularity, _this.popularity) || other.popularity == _this.popularity)&&(identical(other.posterPath, _this.posterPath) || other.posterPath == _this.posterPath)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.firstAirDate, _this.firstAirDate) || other.firstAirDate == _this.firstAirDate)&&(identical(other.softcore, _this.softcore) || other.softcore == _this.softcore)&&(identical(other.video, _this.video) || other.video == _this.video)&&(identical(other.voteAverage, _this.voteAverage) || other.voteAverage == _this.voteAverage)&&(identical(other.voteCount, _this.voteCount) || other.voteCount == _this.voteCount)&&(identical(other.character, _this.character) || other.character == _this.character)&&(identical(other.creditId, _this.creditId) || other.creditId == _this.creditId)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.firstCreditAirDate, _this.firstCreditAirDate) || other.firstCreditAirDate == _this.firstCreditAirDate)&&(identical(other.episodeCount, _this.episodeCount) || other.episodeCount == _this.episodeCount)&&(identical(other.department, _this.department) || other.department == _this.department));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CastCrewCredit;
  return Object.hashAll([runtimeType,_this.adult,_this.backdropPath,const DeepCollectionEquality().hash(_this.genreId),_this.id,_this.title,_this.originalLanguage,_this.originalTitle,_this.originalName,_this.overview,_this.popularity,_this.posterPath,_this.releaseDate,_this.firstAirDate,_this.softcore,_this.video,_this.voteAverage,_this.voteCount,_this.character,_this.creditId,_this.order,_this.mediaType,_this.firstCreditAirDate,_this.episodeCount,_this.department]);
}

@override
String toString() {
  final _this = this as CastCrewCredit;
  return 'CastCrewCredit(adult: ${_this.adult}, backdropPath: ${_this.backdropPath}, genreId: ${_this.genreId}, id: ${_this.id}, title: ${_this.title}, originalLanguage: ${_this.originalLanguage}, originalTitle: ${_this.originalTitle}, originalName: ${_this.originalName}, overview: ${_this.overview}, popularity: ${_this.popularity}, posterPath: ${_this.posterPath}, releaseDate: ${_this.releaseDate}, firstAirDate: ${_this.firstAirDate}, softcore: ${_this.softcore}, video: ${_this.video}, voteAverage: ${_this.voteAverage}, voteCount: ${_this.voteCount}, character: ${_this.character}, creditId: ${_this.creditId}, order: ${_this.order}, mediaType: ${_this.mediaType}, firstCreditAirDate: ${_this.firstCreditAirDate}, episodeCount: ${_this.episodeCount}, department: ${_this.department})';
}


}

/// @nodoc
abstract mixin class $CastCrewCreditCopyWith<$Res>  {
  factory $CastCrewCreditCopyWith(CastCrewCredit value, $Res Function(CastCrewCredit) _then) = _$CastCrewCreditCopyWithImpl;
@useResult
$Res call({
 bool? adult,@JsonKey(name: 'backdrop_path') String? backdropPath,@JsonKey(name: 'genre_ids') List<int>? genreId, int? id, String? title,@JsonKey(name: 'original_language') String? originalLanguage,@JsonKey(name: 'original_title') String? originalTitle,@JsonKey(name: 'original_name') String? originalName, String? overview, double? popularity,@JsonKey(name: 'poster_path') String? posterPath,@JsonKey(name: 'release_date') String? releaseDate,@JsonKey(name: 'first_air_date') String? firstAirDate, bool? softcore, bool? video,@JsonKey(name: 'vote_average') double? voteAverage,@JsonKey(name: 'vote_count') int? voteCount, String? character,@JsonKey(name: 'credit_id') String? creditId, int? order,@JsonKey(name: 'media_type') String? mediaType,@JsonKey(name: 'first_credit_air_date') String? firstCreditAirDate,@JsonKey(name: 'episode_count') int? episodeCount, String? department
});




}
/// @nodoc
class _$CastCrewCreditCopyWithImpl<$Res>
    implements $CastCrewCreditCopyWith<$Res> {
  _$CastCrewCreditCopyWithImpl(this._self, this._then);

  final CastCrewCredit _self;
  final $Res Function(CastCrewCredit) _then;

/// Create a copy of CastCrewCredit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? adult = freezed,Object? backdropPath = freezed,Object? genreId = freezed,Object? id = freezed,Object? title = freezed,Object? originalLanguage = freezed,Object? originalTitle = freezed,Object? originalName = freezed,Object? overview = freezed,Object? popularity = freezed,Object? posterPath = freezed,Object? releaseDate = freezed,Object? firstAirDate = freezed,Object? softcore = freezed,Object? video = freezed,Object? voteAverage = freezed,Object? voteCount = freezed,Object? character = freezed,Object? creditId = freezed,Object? order = freezed,Object? mediaType = freezed,Object? firstCreditAirDate = freezed,Object? episodeCount = freezed,Object? department = freezed,}) {
  return _then(CastCrewCredit(
adult: freezed == adult ? _self.adult : adult // ignore: cast_nullable_to_non_nullable
as bool?,backdropPath: freezed == backdropPath ? _self.backdropPath : backdropPath // ignore: cast_nullable_to_non_nullable
as String?,genreId: freezed == genreId ? _self.genreId : genreId // ignore: cast_nullable_to_non_nullable
as List<int>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,originalLanguage: freezed == originalLanguage ? _self.originalLanguage : originalLanguage // ignore: cast_nullable_to_non_nullable
as String?,originalTitle: freezed == originalTitle ? _self.originalTitle : originalTitle // ignore: cast_nullable_to_non_nullable
as String?,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as double?,posterPath: freezed == posterPath ? _self.posterPath : posterPath // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,firstAirDate: freezed == firstAirDate ? _self.firstAirDate : firstAirDate // ignore: cast_nullable_to_non_nullable
as String?,softcore: freezed == softcore ? _self.softcore : softcore // ignore: cast_nullable_to_non_nullable
as bool?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as bool?,voteAverage: freezed == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as double?,voteCount: freezed == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int?,character: freezed == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as String?,creditId: freezed == creditId ? _self.creditId : creditId // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,firstCreditAirDate: freezed == firstCreditAirDate ? _self.firstCreditAirDate : firstCreditAirDate // ignore: cast_nullable_to_non_nullable
as String?,episodeCount: freezed == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CastCrewCredit].
extension CastCrewCreditPatterns on CastCrewCredit {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CastCrewCredit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CastCrewCredit() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CastCrewCredit value)  $default,){
final _that = this;
switch (_that) {
case _CastCrewCredit():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CastCrewCredit value)?  $default,){
final _that = this;
switch (_that) {
case _CastCrewCredit() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? adult, @JsonKey(name: 'backdrop_path')  String? backdropPath, @JsonKey(name: 'genre_ids')  List<int>? genreId,  int? id,  String? title, @JsonKey(name: 'original_language')  String? originalLanguage, @JsonKey(name: 'original_title')  String? originalTitle, @JsonKey(name: 'original_name')  String? originalName,  String? overview,  double? popularity, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'release_date')  String? releaseDate, @JsonKey(name: 'first_air_date')  String? firstAirDate,  bool? softcore,  bool? video, @JsonKey(name: 'vote_average')  double? voteAverage, @JsonKey(name: 'vote_count')  int? voteCount,  String? character, @JsonKey(name: 'credit_id')  String? creditId,  int? order, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'first_credit_air_date')  String? firstCreditAirDate, @JsonKey(name: 'episode_count')  int? episodeCount,  String? department)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CastCrewCredit() when $default != null:
return $default(_that.adult,_that.backdropPath,_that.genreId,_that.id,_that.title,_that.originalLanguage,_that.originalTitle,_that.originalName,_that.overview,_that.popularity,_that.posterPath,_that.releaseDate,_that.firstAirDate,_that.softcore,_that.video,_that.voteAverage,_that.voteCount,_that.character,_that.creditId,_that.order,_that.mediaType,_that.firstCreditAirDate,_that.episodeCount,_that.department);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? adult, @JsonKey(name: 'backdrop_path')  String? backdropPath, @JsonKey(name: 'genre_ids')  List<int>? genreId,  int? id,  String? title, @JsonKey(name: 'original_language')  String? originalLanguage, @JsonKey(name: 'original_title')  String? originalTitle, @JsonKey(name: 'original_name')  String? originalName,  String? overview,  double? popularity, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'release_date')  String? releaseDate, @JsonKey(name: 'first_air_date')  String? firstAirDate,  bool? softcore,  bool? video, @JsonKey(name: 'vote_average')  double? voteAverage, @JsonKey(name: 'vote_count')  int? voteCount,  String? character, @JsonKey(name: 'credit_id')  String? creditId,  int? order, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'first_credit_air_date')  String? firstCreditAirDate, @JsonKey(name: 'episode_count')  int? episodeCount,  String? department)  $default,) {final _that = this;
switch (_that) {
case _CastCrewCredit():
return $default(_that.adult,_that.backdropPath,_that.genreId,_that.id,_that.title,_that.originalLanguage,_that.originalTitle,_that.originalName,_that.overview,_that.popularity,_that.posterPath,_that.releaseDate,_that.firstAirDate,_that.softcore,_that.video,_that.voteAverage,_that.voteCount,_that.character,_that.creditId,_that.order,_that.mediaType,_that.firstCreditAirDate,_that.episodeCount,_that.department);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? adult, @JsonKey(name: 'backdrop_path')  String? backdropPath, @JsonKey(name: 'genre_ids')  List<int>? genreId,  int? id,  String? title, @JsonKey(name: 'original_language')  String? originalLanguage, @JsonKey(name: 'original_title')  String? originalTitle, @JsonKey(name: 'original_name')  String? originalName,  String? overview,  double? popularity, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'release_date')  String? releaseDate, @JsonKey(name: 'first_air_date')  String? firstAirDate,  bool? softcore,  bool? video, @JsonKey(name: 'vote_average')  double? voteAverage, @JsonKey(name: 'vote_count')  int? voteCount,  String? character, @JsonKey(name: 'credit_id')  String? creditId,  int? order, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'first_credit_air_date')  String? firstCreditAirDate, @JsonKey(name: 'episode_count')  int? episodeCount,  String? department)?  $default,) {final _that = this;
switch (_that) {
case _CastCrewCredit() when $default != null:
return $default(_that.adult,_that.backdropPath,_that.genreId,_that.id,_that.title,_that.originalLanguage,_that.originalTitle,_that.originalName,_that.overview,_that.popularity,_that.posterPath,_that.releaseDate,_that.firstAirDate,_that.softcore,_that.video,_that.voteAverage,_that.voteCount,_that.character,_that.creditId,_that.order,_that.mediaType,_that.firstCreditAirDate,_that.episodeCount,_that.department);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CastCrewCredit implements CastCrewCredit {
  const _CastCrewCredit({this.adult, @JsonKey(name: 'backdrop_path') this.backdropPath, @JsonKey(name: 'genre_ids')  List<int>? genreId, this.id, this.title, @JsonKey(name: 'original_language') this.originalLanguage, @JsonKey(name: 'original_title') this.originalTitle, @JsonKey(name: 'original_name') this.originalName, this.overview, this.popularity, @JsonKey(name: 'poster_path') this.posterPath, @JsonKey(name: 'release_date') this.releaseDate, @JsonKey(name: 'first_air_date') this.firstAirDate, this.softcore, this.video, @JsonKey(name: 'vote_average') this.voteAverage, @JsonKey(name: 'vote_count') this.voteCount, this.character, @JsonKey(name: 'credit_id') this.creditId, this.order, @JsonKey(name: 'media_type') this.mediaType, @JsonKey(name: 'first_credit_air_date') this.firstCreditAirDate, @JsonKey(name: 'episode_count') this.episodeCount, this.department}): _genreId = genreId;
  factory _CastCrewCredit.fromJson(Map<String, dynamic> json) => _$CastCrewCreditFromJson(json);

@override final  bool? adult;
@override@JsonKey(name: 'backdrop_path') final  String? backdropPath;
 final  List<int>? _genreId;
@override@JsonKey(name: 'genre_ids') List<int>? get genreId {
  final value = _genreId;
  if (value == null) return null;
  if (_genreId is EqualUnmodifiableListView) return _genreId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? id;
@override final  String? title;
@override@JsonKey(name: 'original_language') final  String? originalLanguage;
@override@JsonKey(name: 'original_title') final  String? originalTitle;
@override@JsonKey(name: 'original_name') final  String? originalName;
@override final  String? overview;
@override final  double? popularity;
@override@JsonKey(name: 'poster_path') final  String? posterPath;
@override@JsonKey(name: 'release_date') final  String? releaseDate;
@override@JsonKey(name: 'first_air_date') final  String? firstAirDate;
@override final  bool? softcore;
@override final  bool? video;
@override@JsonKey(name: 'vote_average') final  double? voteAverage;
@override@JsonKey(name: 'vote_count') final  int? voteCount;
@override final  String? character;
@override@JsonKey(name: 'credit_id') final  String? creditId;
@override final  int? order;
@override@JsonKey(name: 'media_type') final  String? mediaType;
@override@JsonKey(name: 'first_credit_air_date') final  String? firstCreditAirDate;
@override@JsonKey(name: 'episode_count') final  int? episodeCount;
@override final  String? department;

/// Create a copy of CastCrewCredit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CastCrewCreditCopyWith<_CastCrewCredit> get copyWith => __$CastCrewCreditCopyWithImpl<_CastCrewCredit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CastCrewCreditToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CastCrewCredit&&(identical(other.adult, adult) || other.adult == adult)&&(identical(other.backdropPath, backdropPath) || other.backdropPath == backdropPath)&&const DeepCollectionEquality().equals(other.genreId, _genreId)&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.originalLanguage, originalLanguage) || other.originalLanguage == originalLanguage)&&(identical(other.originalTitle, originalTitle) || other.originalTitle == originalTitle)&&(identical(other.originalName, originalName) || other.originalName == originalName)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.posterPath, posterPath) || other.posterPath == posterPath)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.firstAirDate, firstAirDate) || other.firstAirDate == firstAirDate)&&(identical(other.softcore, softcore) || other.softcore == softcore)&&(identical(other.video, video) || other.video == video)&&(identical(other.voteAverage, voteAverage) || other.voteAverage == voteAverage)&&(identical(other.voteCount, voteCount) || other.voteCount == voteCount)&&(identical(other.character, character) || other.character == character)&&(identical(other.creditId, creditId) || other.creditId == creditId)&&(identical(other.order, order) || other.order == order)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.firstCreditAirDate, firstCreditAirDate) || other.firstCreditAirDate == firstCreditAirDate)&&(identical(other.episodeCount, episodeCount) || other.episodeCount == episodeCount)&&(identical(other.department, department) || other.department == department));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,adult,backdropPath,const DeepCollectionEquality().hash(_genreId),id,title,originalLanguage,originalTitle,originalName,overview,popularity,posterPath,releaseDate,firstAirDate,softcore,video,voteAverage,voteCount,character,creditId,order,mediaType,firstCreditAirDate,episodeCount,department]);
}

@override
String toString() {
    return 'CastCrewCredit(adult: $adult, backdropPath: $backdropPath, genreId: $genreId, id: $id, title: $title, originalLanguage: $originalLanguage, originalTitle: $originalTitle, originalName: $originalName, overview: $overview, popularity: $popularity, posterPath: $posterPath, releaseDate: $releaseDate, firstAirDate: $firstAirDate, softcore: $softcore, video: $video, voteAverage: $voteAverage, voteCount: $voteCount, character: $character, creditId: $creditId, order: $order, mediaType: $mediaType, firstCreditAirDate: $firstCreditAirDate, episodeCount: $episodeCount, department: $department)';
}


}

/// @nodoc
abstract mixin class _$CastCrewCreditCopyWith<$Res> implements $CastCrewCreditCopyWith<$Res> {
  factory _$CastCrewCreditCopyWith(_CastCrewCredit value, $Res Function(_CastCrewCredit) _then) = __$CastCrewCreditCopyWithImpl;
@override @useResult
$Res call({
 bool? adult,@JsonKey(name: 'backdrop_path') String? backdropPath,@JsonKey(name: 'genre_ids') List<int>? genreId, int? id, String? title,@JsonKey(name: 'original_language') String? originalLanguage,@JsonKey(name: 'original_title') String? originalTitle,@JsonKey(name: 'original_name') String? originalName, String? overview, double? popularity,@JsonKey(name: 'poster_path') String? posterPath,@JsonKey(name: 'release_date') String? releaseDate,@JsonKey(name: 'first_air_date') String? firstAirDate, bool? softcore, bool? video,@JsonKey(name: 'vote_average') double? voteAverage,@JsonKey(name: 'vote_count') int? voteCount, String? character,@JsonKey(name: 'credit_id') String? creditId, int? order,@JsonKey(name: 'media_type') String? mediaType,@JsonKey(name: 'first_credit_air_date') String? firstCreditAirDate,@JsonKey(name: 'episode_count') int? episodeCount, String? department
});




}
/// @nodoc
class __$CastCrewCreditCopyWithImpl<$Res>
    implements _$CastCrewCreditCopyWith<$Res> {
  __$CastCrewCreditCopyWithImpl(this._self, this._then);

  final _CastCrewCredit _self;
  final $Res Function(_CastCrewCredit) _then;

/// Create a copy of CastCrewCredit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? adult = freezed,Object? backdropPath = freezed,Object? genreId = freezed,Object? id = freezed,Object? title = freezed,Object? originalLanguage = freezed,Object? originalTitle = freezed,Object? originalName = freezed,Object? overview = freezed,Object? popularity = freezed,Object? posterPath = freezed,Object? releaseDate = freezed,Object? firstAirDate = freezed,Object? softcore = freezed,Object? video = freezed,Object? voteAverage = freezed,Object? voteCount = freezed,Object? character = freezed,Object? creditId = freezed,Object? order = freezed,Object? mediaType = freezed,Object? firstCreditAirDate = freezed,Object? episodeCount = freezed,Object? department = freezed,}) {
  return _then(_CastCrewCredit(
adult: freezed == adult ? _self.adult : adult // ignore: cast_nullable_to_non_nullable
as bool?,backdropPath: freezed == backdropPath ? _self.backdropPath : backdropPath // ignore: cast_nullable_to_non_nullable
as String?,genreId: freezed == genreId ? _self._genreId : genreId // ignore: cast_nullable_to_non_nullable
as List<int>?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,originalLanguage: freezed == originalLanguage ? _self.originalLanguage : originalLanguage // ignore: cast_nullable_to_non_nullable
as String?,originalTitle: freezed == originalTitle ? _self.originalTitle : originalTitle // ignore: cast_nullable_to_non_nullable
as String?,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as double?,posterPath: freezed == posterPath ? _self.posterPath : posterPath // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,firstAirDate: freezed == firstAirDate ? _self.firstAirDate : firstAirDate // ignore: cast_nullable_to_non_nullable
as String?,softcore: freezed == softcore ? _self.softcore : softcore // ignore: cast_nullable_to_non_nullable
as bool?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as bool?,voteAverage: freezed == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as double?,voteCount: freezed == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int?,character: freezed == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as String?,creditId: freezed == creditId ? _self.creditId : creditId // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,firstCreditAirDate: freezed == firstCreditAirDate ? _self.firstCreditAirDate : firstCreditAirDate // ignore: cast_nullable_to_non_nullable
as String?,episodeCount: freezed == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
