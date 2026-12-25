import 'package:material_ui/material_ui.dart';
import '../constants/movie_colors.dart';
import '../utils/app_extension_method.dart';
import '../../core/widgets/movie_text.dart';
import '../../core/widgets/movie_image_widget.dart';
class MovieTvSearchWidget extends StatelessWidget {
  
  final Function()? onTap;
  final String imagePath;
  final String title;
  final String releaseDate;
  final bool hideYrs;
  final String overview;
  final int maxLine;
  final double height;
  final double? voteAverage;

  const MovieTvSearchWidget({
    super.key,
    this.onTap,
    this.imagePath = '',
    this.title = '',
    this.releaseDate = '',
    this.hideYrs = true,
    this.overview = '',
    this.maxLine = 4,
    this.height = 140,
    this.voteAverage
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: height,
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
              imagePath: imagePath.generateImageURL,
              width: 100,
              height: double.maxFinite,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8)
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 8.0,
                  bottom: 10.0,
                  right: 8.0
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MovieText(
                      title: title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: MovieColors.textPrimary
                      ),
                      maxLine: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if ((voteAverage ?? 0.0) > 0.0) ...[
                          Icon(Icons.star, color: MovieColors.primaryColor, size: 12), 
                          MovieText(
                            title: ' ${voteAverage!.toStringAsFixed(1)}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: MovieColors.grey,
                            ),
                          ),
                          if (!releaseDate.isBlank) ...[
                            MovieText(
                              title: ' • ',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: MovieColors.grey.withValues(alpha: 0.6),
                                fontSize: 11
                              ),
                            ),
                          ]
                        ],
                        if (!releaseDate.isBlank) ...[
                          MovieText(
                            title: releaseDate.formatDOB(hideYrs: hideYrs),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: MovieColors.grey,
                            ),
                          ),
                        ],
                      ]
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: MovieText(
                        title: overview,
                        overflow: TextOverflow.ellipsis,
                        maxLine: maxLine,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: MovieColors.textSecondary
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
}