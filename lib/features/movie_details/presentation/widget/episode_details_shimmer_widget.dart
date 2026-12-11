import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class EpisodeDetailsShimmer extends StatelessWidget {

  const EpisodeDetailsShimmer({
    super.key,
    this.episodeCount = 8,
  });

  final int episodeCount;
  static const Color _baseColor = Color(0xFF252525);
  static const Color _highlightColor = Color(0xFF383838);
  static const Color _cardColor = Color(0xFF202020);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Shimmer.fromColors(
        baseColor: _baseColor,
        highlightColor: _highlightColor,
        period: const Duration(milliseconds: 1500),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          shrinkWrap: true,
          children: [
            SizedBox(height: 4),
            _metadataImagePlaceholder,
            SizedBox(height: 12),
            // Season metadata
            _buildMetadata,
            SizedBox(height: 12),
            // Season overview
            _buildOverview,
            SizedBox(height: 14),
            // Episode list
            _guestStars
          ],
        ),
      ),
    );
  }

  Widget get _buildMetadata {
    return Wrap(
      spacing: 8,
      runSpacing: 10,
      children: [
        _metadataPlaceholder,
        _metadataPlaceholder,
        _metadataPlaceholder,
        _metadataPlaceholder,
      ],
    );
  }

  Widget get _metadataPlaceholder {
    return Container(
      width: 76,
      height: 34,
      decoration: ShapeDecoration(
        color: _cardColor,
        shape: StadiumBorder(),
      ),
    );
  }
  Widget get _metadataImagePlaceholder {
    return Container(
      height: 205,
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(8)
      ),
    );
  }

  Widget get _buildOverview {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _placeholder(
          width: double.infinity,
          height: 14,
          radius: 5,
        ),
        const SizedBox(height: 8),
        _placeholder(
          width: double.infinity,
          height: 14,
          radius: 5,
        ),
        const SizedBox(height: 8),
        _placeholder(
          width: 180,
          height: 14,
          radius: 5,
        ),
      ],
    );
  }

  Widget _placeholder({
    required double width,
    required double height,
    double radius = 8,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: _baseColor,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  Widget get _guestStars {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 18,
          width: 100,
          color: Color(0xFF2C2C2C),
        ),
        const SizedBox(height: 12),
        // Cast list shimmer
        SizedBox(
          height: 200,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            scrollDirection: Axis.horizontal,
            itemCount: 15,
            separatorBuilder: (_,_) => SizedBox(
              width: 4
            ),
            itemBuilder: (context, index) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 130,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Color(0xFF2C2C2C),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 14,
                  width: 60,
                  color: Color(0xFF2C2C2C),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

}