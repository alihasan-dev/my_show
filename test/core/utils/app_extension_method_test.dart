import 'package:flutter_test/flutter_test.dart';
import 'package:my_show/core/utils/app_enums.dart';
import 'package:my_show/core/utils/app_extension_method.dart';

void main() {
  group('NumExtensionUtils', () {
    test('parseGender', () {
      expect(0.parseGender, 'Not specified');
      expect(1.parseGender, 'Female');
      expect(2.parseGender, 'Male');
      expect(3.parseGender, 'Non binary');
      expect(10.parseGender, '-');
    });

    test('Format runtime', () {
      expect(34.formatRuntime, '34m');
      expect(134.formatRuntime, '2h 14m');
      expect(0.formatRuntime, '0m');
    });

    test('format rating', () {
      expect(3.0.formattedRating, '3');
      expect(3.4.formattedRating, '3.4');
      expect((-3.4).formattedRating, '0');
    });

    test('cross axis count', () {
      expect(600.getCrossAxisCount, 3);
    });

    test('screen type', () {
      expect(600.screenType, ScreenType.mobile);
      expect(1000.screenType, ScreenType.smallDesktop);
    });
  });
}