import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../domain/entities/season_details_entity.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/movie_text.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/movie_colors.dart';
import '../../../../core/widgets/movie_cast_banner.dart';
import '../../../../core/utils/app_extension_method.dart';
import '../../../../core/widgets/movie_image_widget.dart';
import '../../../../features/movie_details/presentation/widget/movie_action_widget.dart';
class EpisodeDetailsWidget extends HookConsumerWidget {
  
  final String seasonId;
  final String seasonNumber;
  final EpisodeEntity episodeDetails;
  final bool mobileView;
  
  const new({
    required this.seasonId,
    required this.seasonNumber,
    required this.episodeDetails,
    this.mobileView = true,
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
          SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: MovieText(
                    title: episodeDetails.name ?? '',
                    style: theme.bodyMedium?.copyWith(
                      color: MovieColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w500
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => context.pop(),
                  child: Icon(Icons.clear)
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                if (!(episodeDetails.stillPath ?? '').isBlank) ...[
                  MovieImageWidget(
                    imagePath: episodeDetails.stillPath!.generateImageURL
                  ),
                  SizedBox(height: 12),
                ],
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
                    title: AppStrings.guestStar,
                    style: theme.titleMedium?.copyWith(
                      color: MovieColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: mobileView
                    ? 215
                    : 230,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: guestStarList.length,
                      separatorBuilder: (_, _) => SizedBox(
                        width: mobileView
                        ? 2.5
                        : 4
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
                          height: mobileView
                          ? 130
                          : 145,
                          width: mobileView
                          ? 80
                          : 95,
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
          SizedBox(height: 20)
        ],
      ),
    );
  }
}