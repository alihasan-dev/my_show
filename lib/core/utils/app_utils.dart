import 'package:flutter/foundation.dart';
import 'package:my_show/core/utils/app_enums.dart';

abstract class AppUtils {

  static double cardRadius = 12.0;
  static double cardGapHeightMobile = 4.0;
  static double cardGapHeightWeb = 12.0;

  static double getTrendingCardWidth(
    double screenWidth, {
    bool canCalculate = false,
    ScreenType screenType = ScreenType.mobile
  }) {
    if (!canCalculate) return screenType == ScreenType.mobile ? 125 : 150;
    if (screenWidth < 600) {
      // Mobile: Strictly 125 as defined
      return 125.0; 
    } else if (screenWidth < 1100) {
      // Tablet / Laptop: Scale dynamically between mobile and desktop
      return (screenWidth - 48) / 2.5;
    } else {
      // Large Desktop: Cap max width
      return 380.0; 
    }
  }

  // Top-level function that runs inside compute
  static T _parseInIsolate<T>(_ParserArgs<T> args) {
    return args.fromJson(args.data);
  }

  // Common reusable function
  static Future<T> parseResponse<T>(
    dynamic responseData,
    T Function(Map<String, dynamic> json) fromJson,
  ) {
    return compute(
      _parseInIsolate<T>,
      _ParserArgs<T>(responseData as Map<String, dynamic>, fromJson),
    );
  }
  
}

class _ParserArgs<T> {
  final Map<String, dynamic> data;
  final T Function(Map<String, dynamic> json) fromJson;

  _ParserArgs(this.data, this.fromJson);
}



