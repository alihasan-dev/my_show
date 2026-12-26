import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:my_show/core/utils/app_enums.dart';
import '../../domain/entities/season_details_entity.dart';
import '../../../../core/widgets/movie_text.dart';
import '../../../../core/constants/movie_colors.dart';
import '../../../../core/utils/app_extension_method.dart';
import '../../../../core/widgets/movie_image_widget.dart';
import '../../../../features/movie_details/presentation/widget/movie_action_widget.dart';
import '../../../../features/movie_details/presentation/widget/season_details_shimmer.dart';
import '../../../../features/movie_details/presentation/widget/episode_details_widget.dart';
import '../../../../features/movie_details/presentation/provider/season_details_provider.dart';
import '../../../../features/movie_details/presentation/provider/params/session_details_param.dart';
class SeasonDetailsWidget extends HookConsumerWidget {
  
  final String seasonId;
  final String seasonNumber;
  final bool mobileView;
  
  const new({
    required this.seasonId,
    required this.seasonNumber,
    this.mobileView = true,
    super.key
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context).textTheme;
    final seasonDetails = ref.watch(seasonDetailsProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final param = SeasonDetailsParam(id: seasonId, seasonNumber: seasonNumber);
        ref.read(seasonDetailsProvider.notifier).seasonDetails(param);
      });
      return null;
    }, []);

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
          SizedBox(height: mobileView ? 8 : 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: MovieText(
                  title: seasonNumber == '0'
                  ? 'Specials'
                  : 'Season - $seasonNumber',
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
          seasonDetails.when(
            data: (data) {
              return Expanded(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    SizedBox(height: mobileView ? 2 : 2),
                    Row(
                      spacing:8,
                      children: [
                        MovieActionWidget(
                          label: 'Episode - ${(data.episodes?? []).length}', 
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          style: theme.labelMedium?.copyWith(
                            color: MovieColors.textSecondary
                          )
                        ),
                        if (!(data.airDate ?? '').isBlank) ...[
                          MovieActionWidget(
                            label: data.airDate!.formatDOB(hideYrs: true), 
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            style: theme.labelMedium?.copyWith(
                              color: MovieColors.textSecondary
                            )
                          ),
                        ],
                        if ((data.voteAverage ?? 0.0) > 0.0) ...[
                          MovieActionWidget(
                            label: data.voteAverage!.toStringAsFixed(1), 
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
                    if (!(data.overview ?? '').isBlank) ...[
                      SizedBox(height: 10),
                      MovieText(
                        title: data.overview ?? '',
                        style: theme.labelSmall?.copyWith(color: MovieColors.grey),
                      ),
                    ],
                    SizedBox(height: 16),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10,
                      children: List.generate(
                        (data.episodes ?? []).length, 
                        (index) {
                          final episodeItem = (data.episodes ?? [])[index];
                          return InkWell(
                            onTap: () => showEpisodeDetailsDialog(
                              context,
                              episodeItem
                            ),
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              width: double.maxFinite,
                              height: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: MovieColors.grey.withValues(alpha: 0.1),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 12,
                                children: [
                                  MovieImageWidget(
                                    imagePath: (episodeItem.stillPath ?? '').isBlank
                                    ? ''
                                    : (episodeItem.stillPath ?? '').generateImageURL,
                                    width: 80,
                                    height: double.maxFinite,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(8),
                                      bottomLeft: Radius.circular(8)
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        top: 6.0,
                                        bottom: 10.0,
                                        right: 8.0,
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          MovieText(
                                            title: episodeItem.name ?? '',
                                            style: theme.bodyMedium?.copyWith(
                                              color: MovieColors.textPrimary.withValues(alpha: 0.8),
                                              fontSize: 13,
                                              fontWeight: FontWeight.w400
                                            ),
                                            maxLine: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 4),
                                          if ((episodeItem.voteAverage ?? 0.0) >= 0.0 || !(episodeItem.airDate ?? '').isBlank)...[
                                            Row(
                                              children: [
                                                if ((episodeItem.voteAverage ?? 0.0) > 0.0) ...[
                                                  Icon(Icons.star, color: MovieColors.primaryColor, size: 12), 
                                                  MovieText(
                                                    title: ' ${episodeItem.voteAverage!.toStringAsFixed(1)}',
                                                    style: theme.labelSmall?.copyWith(
                                                      color: MovieColors.grey,
                                                      fontSize: 11
                                                    ),
                                                  ),
                                                  if (!(episodeItem.airDate ?? '').isBlank) ...[
                                                    MovieText(
                                                      title: ' • ',
                                                      style: theme.labelSmall?.copyWith(
                                                        color: MovieColors.grey.withValues(alpha: 0.6),
                                                        fontSize: 11
                                                      ),
                                                    ),
                                                  ]
                                                ],
                                                if (!(episodeItem.airDate ?? '').isBlank) ...[
                                                  MovieText(
                                                    title: episodeItem.airDate!.formatDOB(hideYrs: true),
                                                    style: theme.labelSmall?.copyWith(
                                                      color: MovieColors.grey,
                                                      fontSize: 11
                                                    ),
                                                  ),
                                                  if (!(episodeItem.runtime ?? -1).isNegative) ...[
                                                    MovieText(
                                                      title: ' • ',
                                                      style: theme.labelSmall?.copyWith(
                                                        color: MovieColors.grey.withValues(alpha: 0.6),
                                                        fontSize: 11
                                                      ),
                                                    ),
                                                  ]
                                                ],
                                                if (!(episodeItem.runtime ?? -1).isNegative) ...[
                                                  MovieText(
                                                    title: episodeItem.runtime!.formatRuntime,
                                                    style: theme.labelSmall?.copyWith(
                                                      color: MovieColors.grey,
                                                      fontSize: 11
                                                    ),
                                                  ),
                                                ]
                                              ]
                                            ),
                                            const SizedBox(height: 4),
                                          ],
                                          if (episodeItem.episodeNumber != null) ...[
                                            MovieText(
                                              title: 'Episode - ${episodeItem.episodeNumber!.toString()}',
                                              style: theme.labelSmall?.copyWith(
                                                color: MovieColors.grey,
                                                fontSize: 11
                                              ),
                                            ),
                                          ],
                                          const Spacer(),
                                          Expanded(
                                            child: MovieText(
                                              title: (episodeItem.overview ?? '').isBlank
                                              ? '-'
                                              : episodeItem.overview ?? '',
                                              overflow: TextOverflow.ellipsis,
                                              maxLine: 1,
                                              style: theme.labelSmall?.copyWith(
                                                color: MovieColors.grey,
                                                fontSize: 11
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                      ),
                    ),
                  ],
                ),
              );
            }, 
            error: (_, _) => Center(child: Text('Error')), 
            loading: () => SeasonDetailsShimmer()
          ),
          SizedBox(height: 20)
        ],
      ),
    );
  }

  Future<void> showEpisodeDetailsDialog(BuildContext context, EpisodeEntity? episodeDetails, {ScreenType screenType = ScreenType.mobile}) async {
    if (
      seasonId.isBlank || 
      seasonNumber.isBlank || 
      episodeDetails == null || 
      (episodeDetails.guestStars ?? []).isEmpty ||
      !context.mounted
    ) {
      return;
    }
    if (!mobileView) {
      showGeneralDialog(
        context: context, 
        barrierDismissible: true,
        barrierLabel: 'close',
        pageBuilder: (_, a1, _) => ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1.0).animate(a1),
          child: AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            contentPadding: EdgeInsets.zero,
            content: SizedBox(
              height: 600,
              width: 600,
              child: EpisodeDetailsWidget(
                seasonId: seasonId,
                seasonNumber: seasonNumber,
                episodeDetails: episodeDetails,
                mobileView: mobileView,
              )
            ),
          ),
        ),
      );
    } else {
      showModalBottomSheet(
        context: context, 
        isScrollControlled: true,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.62
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20)
          )
        ),
        builder: (_) => EpisodeDetailsWidget(
          seasonId: seasonId,
          seasonNumber: seasonNumber,
          episodeDetails: episodeDetails,
          mobileView: mobileView,
        )
      );
    }
  }
}