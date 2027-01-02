import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:my_show/core/constants/app_strings.dart';
import 'package:my_show/core/network/dio_provider.dart';

void main() {
  setUp(() {
    dotenv.loadFromString(envString: 'API_KEY=test-key');
  });

  test('dio configuration', () {
    final container = ProviderContainer();
    final options = container.read(dioProvider).options;
    expect(options.baseUrl, AppStrings.baseURL);
    expect(options.headers, isA<Map>());
    expect(options.headers['Authorization'], 'Bearer test-key');
  });
}