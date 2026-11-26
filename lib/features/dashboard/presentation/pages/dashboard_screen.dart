import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/label_icon_model.dart';
import '/features/profile/presentation/pages/people_screen.dart';
import '../widgets/bottom_animated_bar.dart';
import '../widgets/dashboard_bottom_bar_item_list.dart';
import '../../../multi_search/presentation/pages/multi_search_screen.dart';
import '../../../../core/constants/movie_colors.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extension_method.dart';
import '../../../../core/widgets/about_us_widget.dart';
import '../../../../core/widgets/movie_image_widget.dart';
import '../../../../core/widgets/movie_text.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../features/movie/presentation/pages/movie_screen.dart';
import '../../../../features/tv/presentation/pages/tv_screen.dart';
class DashboardScreen extends HookConsumerWidget {

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottomSelectedIndex = useState<int>(0);
    final widgetList = [
      const MoviesScreen(),
      const TvScreen(),
      const PeopleScreen(),
      const MultiSearchScreen()
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final mobileView = constraints.maxWidth.screenType == ScreenType.mobile;
        final bottomBarItemList = <LabelIcon>[...bottomBarIconList, if (!mobileView) LabelIcon(title: AppStrings.about, iconData: Icons.info)];
        return Scaffold(
          // appBar: AppBar(toolbarHeight: 0,),
          body: Container(
            padding: EdgeInsets.symmetric(horizontal: mobileView ? 0.0 : 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Constrained Header
                if (!mobileView) ...[
                  WebHeader(
                    selectedIndex: bottomSelectedIndex.value,
                    bottomBarItemList: bottomBarItemList,
                    onTap: (index) {
                      if (index == bottomBarItemList.length - 1) {
                        showGeneralDialog(
                          context: context, 
                          barrierDismissible: true,
                          barrierLabel: 'close',
                          pageBuilder: (_, a1, _) => ScaleTransition(
                            scale: Tween<double>(begin: 0.8, end: 1.0).animate(a1),
                            child: const AboutScreen()
                          ),
                        );
                        return;
                      }
                      bottomSelectedIndex.value = index;
                    },
                  )
                ] else ... [
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 14),
                  //   child: SizedBox(
                  //     height: 54,
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         MovieImageWidget(
                  //           imagePath: 'lib/core/assets/images/my_show_logo.png',
                  //           onTap: () => bottomSelectedIndex.value = 0,
                  //           disableHover: true,
                  //           height: 36,
                  //           width: 36,
                  //         ),
                  //         Row(
                  //           children: [
                  //             TextButton.icon(
                  //               onPressed: () => context.pushNamed(
                  //                 AppRoutes.watchlistFav,
                  //                 queryParameters: {
                  //                   'type': WatchlistFavType.watchlist.name
                  //                 }
                  //               ), 
                  //               label: MovieText(
                  //                 title: 'Watchlist',
                  //                 style: TextStyle(
                  //                   fontSize: 13,
                  //                   color: MovieColors.white
                  //                 ),
                  //               ),
                  //               icon: Icon(
                  //                 Icons.bookmark_border, 
                  //                 size: 18, 
                  //                 color: MovieColors.white
                  //               ),
                  //             ),
                  //             TextButton.icon(
                  //               onPressed: () => context.pushNamed(
                  //                 AppRoutes.watchlistFav,
                  //                 queryParameters: {
                  //                   'type': WatchlistFavType.favourite.name
                  //                 }
                  //               ), 
                  //               label: MovieText(
                  //                 title: 'Favorite',
                  //                 style: TextStyle(
                  //                   fontSize: 13,
                  //                   color: MovieColors.white
                  //                 ),
                  //               ),
                  //               icon: Icon(
                  //                 Icons.favorite_border, 
                  //                 size: 18, 
                  //                 color: MovieColors.white
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // )
                ],
                // 2. Constrained Body Area
                Expanded(
                  child: widgetList[bottomSelectedIndex.value]
                ),
              ],
            ),
          ),
          bottomNavigationBar: !mobileView
          ? null
          : ValueListenableBuilder<int>(
            valueListenable: bottomSelectedIndex,
            builder: (_, selectedIndex, _) {
              return MovieBottomNavigation(
                selectedIndex: selectedIndex,
                bottomBarItemList: bottomBarItemList,
                onChanged: (index) {
                  bottomSelectedIndex.value = index;
                },
              );
            },
          ),
        );
      }
    );
  }
}

class WebHeader extends HookConsumerWidget {

  final int selectedIndex;
  final Function(int)? onTap;
  final List<LabelIcon> bottomBarItemList;

  const WebHeader({
    this.selectedIndex = 0,
    this.onTap,
    this.bottomBarItemList = const [],
    super.key
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (bottomBarItemList.isEmpty) return SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: SizedBox(
        height: 54,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 24,
              children: [
                MovieImageWidget(
                  imagePath: 'lib/core/assets/images/my_show_logo.png',
                  onTap: () => onTap?.call(0),
                  disableHover: true,
                  height: 36,
                  width: 36,
                ),
                SizedBox(width: 5),
                ...List.generate(
                  bottomBarItemList.length, 
                  (index) {
                    final item = bottomBarItemList[index];
                    final isSelected = selectedIndex == index;
                    return InkWell(
                      onTap: () => onTap?.call(index),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 6),
                        decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(
                            color: isSelected
                            ?MovieColors.primaryColor
                            :MovieColors.transparent,
                            width: 1.4
                          ))
                        ),
                        child: MovieText(
                          title: item.title,
                          style: TextStyle(
                            fontSize: 13,
                            color: isSelected
                            ?MovieColors.white
                            :MovieColors.grey
                          ),
                        ),
                      ),
                    );
                  }
                ),
              ],
            ),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () => context.pushNamed(
                    AppRoutes.watchlistFav,
                    queryParameters: {
                      'type': WatchlistFavType.watchlist.name
                    }
                  ), 
                  label: MovieText(
                    title: 'Watchlist',
                    style: TextStyle(
                      fontSize: 13,
                      color: MovieColors.white
                    ),
                  ),
                  icon: Icon(
                    Icons.bookmark_border, 
                    size: 18, 
                    color: MovieColors.white
                  ),
                ),
                TextButton.icon(
                  onPressed: () => context.pushNamed(
                    AppRoutes.watchlistFav,
                    queryParameters: {
                      'type': WatchlistFavType.favourite.name
                    }
                  ), 
                  label: MovieText(
                    title: 'Favorite',
                    style: TextStyle(
                      fontSize: 13,
                      color: MovieColors.white
                    ),
                  ),
                  icon: Icon(
                    Icons.favorite_border, 
                    size: 18, 
                    color: MovieColors.white
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

}