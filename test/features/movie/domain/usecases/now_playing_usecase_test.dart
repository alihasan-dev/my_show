import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_show/core/utils/custom_exception.dart';
import 'package:my_show/features/movie/domain/entities/trending_movie_entity.dart';
import 'package:my_show/features/movie/domain/repository/movie_repository.dart';
import 'package:my_show/features/movie/domain/usecases/now_playing_usecase.dart';

class MockDashboardRepository extends Mock implements DashboardRepository {}
void main() {
  late MockDashboardRepository mockDashboardRepository;
  // late ProviderContainer container;
  late NowPlayingUsecase nowPlayingUsecase;

  setUp(() {
    mockDashboardRepository = MockDashboardRepository();
    // container = ProviderContainer.test(
    //   retry: (retryCount, error) => null,
    //   overrides: [
    //     dashboardRepositoryProvider.overrideWithValue(mockDashboardRepository)
    //   ]
    // );
    nowPlayingUsecase = NowPlayingUsecase(mockDashboardRepository);
  });
  group('now playing usecase testing', () {
    test('valid test case', () async {
      final fakeTrendingMovieEntity = TrendingMoviesEntity(
        page: 1,
        result: [
          TrendingMovie(
            adult: false,
            backdropPath: '/bg.jpg',
            id: 1,
            title: 'Inception',
            originalTitle: 'Inception',
            overview: 'Dream heist',
            posterPath: '/poster.jpg',
            mediaType: 'movie',
            originalLanguage: 'en',
            genreId: [28],
            popularity: 100.0,
            releaseDate: '2010-07-16',
            video: false,
            voteAverage: 8.8,
            voteCount: 30000,
          ),
          TrendingMovie(
            adult: false,
            backdropPath: '/bg.jpg',
            id: 1,
            title: 'Iron Man',
            originalTitle: 'Iron Man',
            overview: 'SciFi',
            posterPath: '/poster.jpg',
            mediaType: 'movie',
            originalLanguage: 'en',
            genreId: [28],
            popularity: 100.0,
            releaseDate: '2010-07-16',
            video: false,
            voteAverage: 8.8,
            voteCount: 30000,
          ),
        ],
        totalPages: 1,
        totalResult: 2
      ); 
      when(() => mockDashboardRepository.nowPlayingMovies(page: 1)).thenAnswer((_) async => Right(fakeTrendingMovieEntity));
      // final provider = container.read(nowPlayingUseCaseProvider);
      final response = await nowPlayingUsecase.nowPlaying();
      expect(response, Right(fakeTrendingMovieEntity));
      verify(() => mockDashboardRepository.nowPlayingMovies(page: 1)).called(1);
    });

  });

  test('return custom failure', () async {
    final mockFailure = CustomFailureException(message: 'no internet connection');
    when(() => mockDashboardRepository.nowPlayingMovies(page: 1)).thenAnswer((_) async => Left(mockFailure));
    final response = await nowPlayingUsecase.nowPlaying();
    expect(response, Left(mockFailure));
    // verify(() => )
  });
}