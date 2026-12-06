import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:my_show/core/utils/app_extension_method.dart';
import '../../../../core/utils/app_utils.dart';
import '/core/network/api_end_points.dart';
import '/core/network/dio_provider.dart';
import '/features/movie/data/models/trending_movies_model.dart';
import '/features/movie_details/data/models/cast_model.dart';
import '/features/movie_details/data/models/movie_keyword_model.dart';
import '../models/episode_details_model.dart';
import '../models/movie_award_model.dart';
import '../models/release_dates_model.dart';
import '../models/season_details_model.dart';
import '../models/video_model.dart';
import '../models/watch_provider_model.dart';
import '../models/movie_details_model.dart';

abstract interface class MovieDetailsRemoteDatasource {

  Future<MovieDetailsModel> movieDetails({required String id, required String type}); 

  Future<CastModel> movieCast({required String id, required String type}); 

  Future<TrendingMoviesResponse> movieRecommentation({required String id, required String type}); 

  Future<MovieKeywordModel> movieKeywords({required String id, required String type}); 

  Future<VideoModel> movieVideo({required String id, required String type}); 

  Future<AwardModel> movieAwards({required String id}); 

  Future<WatchProviderModel> watchProvider({required String id, required String type}); 

  Future<ReleaseDatesModel> releaseDates({required String id}); 

  Future<SeasonDetailsModel> seasonDetails({required String id, required String seasonNumber}); 

  Future<EpisodeDetailsModel> episodeDetails({required String id, required String seasonNumber, required String episodeNumber}); 
}

class MovieDetailsRemoteDatasourceImp implements MovieDetailsRemoteDatasource {

  final Dio dioClient;
  MovieDetailsRemoteDatasourceImp(this.dioClient);

  @override
  Future<MovieDetailsModel> movieDetails({required String id, required String type}) async {
    try {
      final response = await dioClient.get('${ApiEndPoints.movieDetails}$type/$id');
      if (response.statusCode == 200) {
        // return MovieDetailsModel.fromJson(response.data);
        return await AppUtils.parseResponse(response.data, MovieDetailsModel.fromJson);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }

  @override
  Future<CastModel> movieCast({required String id, required String type}) async {
    try {
      final response = await dioClient.get('/3/$type/$id/credits');
      if (response.statusCode == 200) {
        // return CastModel.fromJson(response.data);
        return await AppUtils.parseResponse(response.data, CastModel.fromJson);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }

  @override
  Future<TrendingMoviesResponse> movieRecommentation({required String id, required String type}) async {
    try {
      final response = await dioClient.get('/3/$type/$id/recommendations');
      if (response.statusCode == 200) {
        // return TrendingMoviesResponse.fromJson(response.data);
        return await AppUtils.parseResponse(response.data, TrendingMoviesResponse.fromJson);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }
  
  @override
  Future<MovieKeywordModel> movieKeywords({required String id, required String type}) async {
    try {
      final response = await dioClient.get('/3/$type/$id/keywords');
      if (response.statusCode == 200) {
        // return MovieKeywordModel.fromJson(response.data);
        return await AppUtils.parseResponse(response.data, MovieKeywordModel.fromJson);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }
  
  @override
  Future<VideoModel> movieVideo({required String id, required String type}) async {
    try {
      final response = await dioClient.get('/3/$type/$id/videos');
      if (response.statusCode == 200) {
        // return VideoModel.fromJson(response.data);
        return await AppUtils.parseResponse(response.data, VideoModel.fromJson);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }
  
  @override
  Future<AwardModel> movieAwards({required String id}) async {
    String omdbApiKey = '';
    if (kIsWeb || kIsWasm) {
      omdbApiKey = const String.fromEnvironment('OMDB_API_KEY');
    } else {
      omdbApiKey = dotenv.get('OMDB_API_KEY');
    }
    if (omdbApiKey.isBlank) throw Exception('Invalid OMDB API Key');
    try {
      final response = await dioClient.get(
        'https://www.omdbapi.com/?i=$id&apikey=$omdbApiKey',
        options: Options(headers: {'Accept': 'application/json'})
      );
      if (response.statusCode == 200) {
        return await AppUtils.parseResponse(response.data, AwardModel.fromJson);
        // return AwardModel.fromJson(response.data);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }
  
  @override
  Future<WatchProviderModel> watchProvider({required String id, required String type}) async {
    try {
      final response = await dioClient.get('/3/$type/$id/watch/providers');
      if (response.statusCode == 200) {
        // return WatchProviderModel.fromJson(response.data);
        return await AppUtils.parseResponse(response.data, WatchProviderModel.fromJson);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }

  @override
  Future<ReleaseDatesModel> releaseDates({required String id}) async {
    try {
      final response = await dioClient.get('${ApiEndPoints.movieDetails}movie/$id/release_dates');
      if (response.statusCode == 200) {
        // return ReleaseDatesModel.fromJson(response.data);
        return await AppUtils.parseResponse(response.data, ReleaseDatesModel.fromJson);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }

  @override
  Future<EpisodeDetailsModel> episodeDetails({required String id, required String seasonNumber, required String episodeNumber}) async {
    try {
      final response = await dioClient.get('${ApiEndPoints.movieDetails}tv/$id/season/$seasonNumber/episode/$episodeNumber?language=en-US');
      if (response.statusCode == 200) {
        // return EpisodeDetailsModel.fromJson(response.data);
        return await AppUtils.parseResponse(response.data, EpisodeDetailsModel.fromJson);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }

  @override
  Future<SeasonDetailsModel> seasonDetails({required String id, required String seasonNumber}) async {
    try {
      final response = await dioClient.get('${ApiEndPoints.movieDetails}tv/$id/season/$seasonNumber?language=en-US');
      if (response.statusCode == 200) {
        // return SeasonDetailsModel.fromJson(response.data);
        return await AppUtils.parseResponse(response.data, SeasonDetailsModel.fromJson);
      }
      throw Exception();
    } catch (e) {
      throw Exception();   
    }
  }
  
}

final movieDetailsRemoteDataSourceProvider = Provider<MovieDetailsRemoteDatasource>((ref) {
  final apiClient = ref.read(dioProvider);
  return MovieDetailsRemoteDatasourceImp(apiClient);
});