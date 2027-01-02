import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_show/core/network/check_connectivity.dart';
import 'package:my_show/features/movie/data/datasource/movie_remote_datasource.dart';
import 'package:my_show/features/movie/data/models/trending_movies_model.dart';
import 'package:my_show/features/movie/data/repository/movie_repository_imp.dart';

class MockCheckConnectivity extends Mock implements CheckConnectivity {}

class MockDashboardRemoteDatasource extends Mock implements DashboardRemoteDatasource {}

void main() {

  late MockCheckConnectivity mockCheckConnectivity;
  late MockDashboardRemoteDatasource mockDashboardRemoteDatasource;
  late DashboardRepositoryImp dashboardRepositoryImp;

  setUp(() {
    mockCheckConnectivity = MockCheckConnectivity();
    mockDashboardRemoteDatasource = MockDashboardRemoteDatasource();
    dashboardRepositoryImp = DashboardRepositoryImp(mockCheckConnectivity, mockDashboardRemoteDatasource);
  });


  group('test movie repo implementation', () {

    test('valid test case', () async {
      final fakeResponse = TrendingMoviesResponse(
        page: 1,
        totalPages: 5,
        totalResults: 100,
        results: [
          MovieResult(
            id: 1,
            title: 'Inception',
            originalTitle: 'Inception',
            releaseDate: '2010-07-16',
            mediaType: 'movie',
            voteAverage: 8.8,
          ),
          // TV fallback + null defaults
          MovieResult(
            name: 'Dark',
            originalName: 'Dark',
            firstAirDate: '2017-12-01',
          ),
        ],
      );

      when(() => mockCheckConnectivity.hasConnection).thenAnswer((_) async => true);
      when(() => mockDashboardRemoteDatasource.trendingMovies()).thenAnswer((_) async => fakeResponse);
      final response = await dashboardRepositoryImp.trendingMovies();
      response.fold(
        (l) => fail('Expected Right, got Left: $l'),
        (right) {
          expect(right.page, 1);
          expect(right.totalPages, 5);
          expect(right.totalResult, 100);
          expect(right.result.length, 2);
          expect(right.result[0].title, 'Inception');
          expect(right.result[1].title, 'Dark');
          expect(right.result[1].id, -1);
          expect(right.result[1].mediaType, 'movie');
        }
      );
      verify(() => mockCheckConnectivity.hasConnection).called(1);
      verify(() => mockDashboardRemoteDatasource.trendingMovies()).called(1);
    });
  });
}