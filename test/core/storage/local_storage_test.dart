import 'package:flutter_test/flutter_test.dart';
import 'package:my_show/core/storage/local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late LocalStorage localStorage;
  late SharedPreferences sharedPreferences;

  const appPrefKey = 'RECENT_SEARCH';

  const useLoggedIn = 'USER_LOGGED_IN';

  const missingKey = 'MISSING_KEY';

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    sharedPreferences = await SharedPreferences.getInstance();
    localStorage = LocalStorage(sharedPreferences);
  });

  group('String', () {
    test('setString and getString store and reterieve the value', () async {
      final result = await localStorage.setString(appPrefKey, 'Asteria');
      expect(result, isTrue);
      expect(localStorage.getString(appPrefKey), 'Asteria');
    });

    test('getString returns null when key does not exist', () {
      expect(localStorage.getString('missing'), isNull);
    });
  });

  group('Bool', () {
    test('setBool and getBool store and retrieve value', () async {
      final result = await localStorage.setBool(useLoggedIn, false);
      expect(result, isTrue);
      expect(localStorage.getBool(useLoggedIn), false);
      // verify(() => localStorage.getBool(useLoggedIn)).called(2);
    });

    test('getBool returns default value when key does not exist', () {
      expect(localStorage.getBool(missingKey), isFalse);
    });
  });

}