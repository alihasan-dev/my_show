import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import '../constants/app_strings.dart';
import '../../core/utils/app_enums.dart';
import '../../core/utils/language_code.dart';
extension NumExtensionUtils on num {

  String get parseGender {
    try {
      final gender = this;
      switch (gender) {
        case 0:
          return 'Not specified';
        case 1:
          return 'Female';
        case 2:
          return 'Male';
        case 3:
          return 'Non binary';
        default:
          return '-';
      }
    } catch (e) {
      return '-';
    }
  }

  String get formatRuntime {
    final minutes = this;
    final hours = minutes ~/ 60; // integer division
    final mins = minutes % 60;   // remainder
    if (hours <=0) return '${mins}m';
    if (mins == 0) return '${hours * 60}m';
    return "${hours}h ${mins}m";
  }

  String get formattedRating {
    if (isNegative) return '0';
    return this % 1 == 0
    ? toInt().toString()
    : toString();
  }

  Color get getRatingColor {
    var rating = clamp(0.0, 1.0);
    if (rating >= 0.90) {
      return const Color(0xFF2E7D32); // Dark Green
    } else if (rating >= 0.80) {
      return const Color(0xFF43A047); // Green
    } else if (rating >= 0.70) {
      return const Color(0xFF7CB342); // Light Green
    } else if (rating >= 0.60) {
      return const Color(0xFFFDD835); // Yellow
    } else if (rating >= 0.50) {
      return const Color(0xFFFFB300); // Amber
    } else if (rating >= 0.40) {
      return const Color(0xFFFB8C00); // Orange
    } else if (rating >= 0.30) {
      return const Color(0xFFF4511E); // Deep Orange
    } else {
      return const Color(0xFFD32F2F); // Red
    }
  }

  int get getCrossAxisCount {
    final width = this;
    if (width < 650) return 3;       // Mobile
    if (width < 1000) return 4;       // Tablet
    if (width < 1200) return 5;      // Small Desktop
    if (width < 1500) return 6;      // Medium Desktop
    return 7;                        // Large Desktop
  }

  ScreenType get screenType {
    final width = this;
    if (width < 650) {
      return ScreenType.mobile;
    }
    if (width < 1000) {
      return ScreenType.tablet;
    }
    if (width < 1200) {
      return ScreenType.smallDesktop;
    }
    if (width < 1500) {
      return ScreenType.mediumDesktop;
    }
    return ScreenType.largeDesktop;
  }

  String get formatVoteAverage {
    try {
      var vote = this;
      // Check if the number has no decimal part (e.g., 4.0)
      ///as per IMDb showing trailing zero
      // if (vote % 1 == 0) {
      //   return vote.toInt().toString();
      // }

      // Otherwise, return the decimal value (e.g., 5.6)
      // Using toStringAsFixed(1) ensures 5.678 becomes "5.7"
      return vote.toStringAsFixed(1); 
    } catch (e) {
      return '';
    }
  }

}

extension StringExtensionUtils on String {

  String formatDOB({bool hideYrs = false}) {
    try {
      String input = this;
      if (input.isBlank) return '-';
      final dob = DateTime.parse(input);
      final newDate = DateTime(dob.year, dob.month, dob.day);
      String formattedDate = DateFormat("MMM d, y").format(newDate);
      if (hideYrs) return formattedDate;
      // Calculate age
      String age = calculateAge(newDate);
      return "$formattedDate ($age)";
    } catch (e) {
      return '-';
    }
  }

  String ageDifference({required String birthDay}) {
    try {
      final deathDay = this;
      if (deathDay.isBlank && birthDay.isBlank) return '-';
      if (deathDay.isBlank && !birthDay.isBlank) {
        return birthDay.formatDOB();
      }
      if (!deathDay.isBlank && birthDay.isBlank) {
        return 'N/A - ${birthDay.formatDOB()}';
      }
      final birthDate = DateTime.parse(birthDay);
      final deathDate = DateTime.parse(deathDay);
      final ageDiff = calculateAge(birthDate, from: deathDate);
      return '${birthDay.formatDOB(hideYrs: true)} - ${deathDay.formatDOB(hideYrs: true)} ($ageDiff)';
    } catch (e) {
      return '-';
    }
  }

  String get releaseYear {
    try {
      String input = this;
      if (input.isBlank) return '';
      final dob = DateTime.parse(input);
      return '${dob.year}';
    } catch (_) {
      return '';
    }
  }

  String get formatLanguage {
    try {
      final languageCode = this;
      if (languageCode.isBlank) return '-';
      return languageMap[languageCode] ?? '-';
    } catch (e) {
      return '-';
    }
  }

  String get capitalize {
    try {
      String value = this;
      if (value.isBlank) return value;
      return value[0].toUpperCase() + value.substring(1).toLowerCase();
    } catch (e) {
      return this;
    }
  }

  String get nameAvatarLabel {
    try {
      String value = this;
      if (value.isBlank) return value;
      return value[0].toUpperCase();
    } catch (e) {
      return this;
    }
  }

  String get capitalizeWord {
    try {
      String value = this;
      if (value.isBlank) return value;
      return value.split(' ').map((item) => item.capitalize).join(' ');
    } catch (e) {
      return this;
    }
  }

  String get handleEmptyName {
    return isBlank ? 'Anonymous' : this;
  }

  bool get isBlank {
    try {
      return trim().isEmpty;
    } catch (e) {
      return false;
    }
  }

  String get generateImageURL {
    try {
      return "${AppStrings.imageBaseURL}$this";
    } catch (e) {
      return this;
    }
  }

  String get replaceNA {
    return toLowerCase().contains('n/a') ? '-' : this;
  }

  String get generateYouTubeThumbnail {
    final videoId = this;
    return videoId.isBlank
    ? ''
    : "https://img.youtube.com/vi/$videoId/sddefault.jpg";
  }

  String get generateYouTubeURL {
    final videoId = this;
    return videoId.isBlank
    ? ''
    : "https://www.youtube.com/watch?v=$videoId";
  }

  Color get badgeColor {
    final mediaType = toLowerCase();
    switch (mediaType) {
      case 'movie':
        return const Color(0xff2EC5FF);
      case 'tv':
      case 'tv show':
        return const Color(0xffFFB347);
      case 'person':
        return const Color(0xff67D76B);
      default:
        return Colors.grey;
    }
  }

}

extension ImageErrorExtensionUtils on ImageErrorIconSize {
  
  double get errorIconSize {
    switch (this) {
      case ImageErrorIconSize.small:
        return 30.0;
      case ImageErrorIconSize.medium:
        return 40.0;
      case ImageErrorIconSize.large:
        return 54.0;
    }
  }
}

String calculateAge(DateTime birthDate, {DateTime? from}) {
  final today = from ?? DateTime.now();
  int age = today.year - birthDate.year;
  int months = today.month - birthDate.month;
  int days = today.day - birthDate.day;
  if (months.isNegative) age-=1;
  if (age != 0) {
    return '$age Yrs';
  } else {
    if (months != 0 && !days.isNegative) {
      return '$months Mths';
    } else {
      return days == 0 ? 'Today' : '$days Days';
    }
  }
}

