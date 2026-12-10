import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
// import '../../../../features/movie_details/presentation/provider/episode_details_provider.dart';
// import '../../../../features/movie_details/presentation/provider/params/episode_details_param.dart';
// import '../../../../features/movie_details/presentation/widget/episode_details_shimmer_widget.dart' show EpisodeDetailsShimmer;
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/movie_cast_banner.dart';
import '../../../../core/widgets/movie_text.dart';
import '../../../../core/constants/movie_colors.dart';
import '../../../../core/utils/app_extension_method.dart';
import '../../../../core/widgets/movie_image_widget.dart';
import '../../../../features/movie_details/presentation/widget/movie_action_widget.dart';
import '../../domain/entities/season_details_entity.dart';

class EpisodeDetailsWidget extends HookConsumerWidget {
  
  final String seasonId;
  final String seasonNumber;
  // final String episodeNumber;
  // final String episodeName;
  final EpisodeEntity episodeDetails;
  
  const new({
    required this.seasonId,
    required this.seasonNumber,
    // required this.episodeNumber,
    // required this.episodeName,
    required this.episodeDetails,
    super.key
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context).textTheme;
    final guestStarList = episodeDetails.guestStars ?? [];
    // final episodeDetails = ref.watch(episodeDetailsProvider);

    // useEffect(() {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     final param = EpisodeDetailsParam(
    //       id: seasonId, 
    //       seasonNumber: seasonNumber,
    //       episodeNumber: episodeNumber
    //     );
    //     ref.read(episodeDetailsProvider.notifier).episodeDetails(param);
    //   });
    //   return null;
    // }, []);
    // return EpisodeDetailsShimmer();
    return Container(
      decoration: BoxDecoration(
        color: MovieColors.white.withValues(alpha: 0.03),
        borderRadius: kIsWeb
        ? BorderRadius.all(Radius.circular(20))
        : BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20)
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: MovieText(
                  title: episodeDetails.name ?? '',
                  style: theme.bodyMedium?.copyWith(
                    color: MovieColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w500
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(-6, 0),
                child: CloseButton()
              ),
            ],
          ),
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                MovieImageWidget(imagePath: episodeDetails.stillPath!.generateImageURL),
                SizedBox(height: 12),
                Row(
                  spacing:8,
                  children: [
                    MovieActionWidget(
                      label: 'S$seasonNumber • E${episodeDetails.episodeNumber}', 
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      style: theme.labelMedium?.copyWith(
                        color: MovieColors.textSecondary
                      )
                    ),
                    if (!(episodeDetails.airDate ?? '').isBlank) ...[
                      MovieActionWidget(
                        label: episodeDetails.airDate!.formatDOB(hideYrs: true), 
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        style: theme.labelMedium?.copyWith(
                          color: MovieColors.textSecondary
                        )
                      ),
                    ],
                    if (!(episodeDetails.runtime ?? -1).isNegative) ...[
                      MovieActionWidget(
                        label: episodeDetails.runtime!.formatRuntime, 
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        style: theme.labelMedium?.copyWith(
                          color: MovieColors.textSecondary
                        )
                      ),
                    ],
                    if ((episodeDetails.voteAverage ?? 0.0) > 0.0) ...[
                      MovieActionWidget(
                        label: episodeDetails.voteAverage!.toStringAsFixed(1), 
                        icon: Icons.star,
                        iconColor: MovieColors.primaryColor,
                        iconSize: 16,
                        spacing: 5,
                        backgroundColor: MovieColors.primaryColor.withValues(alpha: 0.1),
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                    ]
                  ],
                ),
                if (!(episodeDetails.overview ?? '').isBlank) ...[
                  SizedBox(height: 10),
                  MovieText(
                    title: episodeDetails.overview ?? '',
                    style: theme.labelSmall?.copyWith(color: MovieColors.grey),
                  ),
                ],
                SizedBox(height: 14),
                if (guestStarList.isNotEmpty) ...[
                  MovieText(
                    title: 'Guest Stars',
                    style: theme.titleMedium?.copyWith(
                      color: MovieColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 216,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: guestStarList.length,
                      separatorBuilder: (_, _) => SizedBox(
                        width: 4
                      ),
                      itemBuilder: (_, index) {
                        final cast = guestStarList[index];
                        return MovieCastBanner(
                          onTap: () {
                            if (cast.id == null) return;
                            context.pushNamed(
                              AppRoutes.profile,
                              queryParameters: {'userId': '${cast.id}'}
                            );
                          },
                          imagePath: (cast.profilePath ?? '').generateImageURL,
                          title: cast.name ?? '',
                          subTitle: cast.character ?? '',
                          radius: 6,
                          height: 130,
                          width: 80,
                          titleFontSize: 11,
                          subTitleFontSize: 9,
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
          // episodeDetails.when(
          //   data: (data) {
          //   }, 
          //   error: (_, _) => Center(child: Text('Error')), 
          //   loading: () => EpisodeDetailsShimmer()
          // ),
          SizedBox(height: 20)
        ],
      ),
    );
  }
}