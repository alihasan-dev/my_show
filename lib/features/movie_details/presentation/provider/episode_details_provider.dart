import 'package:hooks_riverpod/legacy.dart';
import 'package:my_show/features/movie_details/presentation/provider/params/episode_details_param.dart';
import 'package:riverpod/riverpod.dart';
import '../../domain/entities/episode_details_entity.dart';
import '../../domain/usecases/tv_season_details_usecase.dart';

class EpisodeDetailsProvider extends StateNotifier<AsyncValue<EpisodeDetailsEntity>> {


  final TvSeasonEpisodeDetailsUsecase tvSeasonEpisodeDetailsUsecase;

  EpisodeDetailsProvider(this.tvSeasonEpisodeDetailsUsecase) : super(AsyncValue.loading());

  Future<void> episodeDetails(EpisodeDetailsParam param) async {
    final response = await tvSeasonEpisodeDetailsUsecase.episodeDetails(id: param.id, seasonNumber: param.seasonNumber, episodeNumber: param.episodeNumber);
    response.fold(
      (left) {
        state = AsyncValue.error(left.message, StackTrace.current);
      },
      (right) {
        state = AsyncValue.data(right);
      }
    );
  }

}

final episodeDetailsProvider = StateNotifierProvider.autoDispose((ref) {
  final seasonEpisodeDetailsUsecase = ref.read(tvSeasonEpisodeDetailsUseCaseProvider);
  return EpisodeDetailsProvider(seasonEpisodeDetailsUsecase);
});

