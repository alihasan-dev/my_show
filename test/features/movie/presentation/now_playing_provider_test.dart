
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_show/core/utils/custom_exception.dart';
import 'package:my_show/features/movie/domain/entities/trending_movie_entity.dart';
import 'package:my_show/features/movie/domain/usecases/now_playing_usecase.dart';
import 'package:my_show/features/movie/presentation/provider/now_playing_provider.dart';

class MockNowPlayingUsecase extends Mock implements NowPlayingUsecase {}

void main() {
  late MockNowPlayingUsecase mockNowPlayingUsecase;

  late ProviderContainer container;

  setUp(() {
    mockNowPlayingUsecase = MockNowPlayingUsecase();
    container = ProviderContainer.test(
      retry: (retryCount, error) => null,
      overrides: [
        nowPlayingUseCaseProvider.overrideWithValue(mockNowPlayingUsecase)
      ]
    );
  });

  test('return TrendingMoviesEntity when usecase return Right', () async {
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

    when(() => mockNowPlayingUsecase.nowPlaying()).thenAnswer((_) async => Right(fakeTrendingMovieEntity));

    final data = await container.read(nowPlayingProvider.future);

    expect(data, fakeTrendingMovieEntity);
    
    expect(data.result.first.title, 'Inception');

    verify(() => mockNowPlayingUsecase.nowPlaying()).called(1);

  });

  test('throws CustonFailureException when usecase returns Left', () async {
    
    final mockFailure = CustomFailureException(message: 'No internet connection');

    when(() => mockNowPlayingUsecase.nowPlaying()).thenAnswer((_) async => Left(mockFailure));

    // final data = await container.read(nowPlayingProvider.future); ///it's failing because here the expection is throw
    // expect(data, throwsA(same(mockFailure)));

    await expectLater(
      container.read(nowPlayingProvider.future),
      throwsA(same(mockFailure)),
    );

    verify(() => mockNowPlayingUsecase.nowPlaying()).called(1);

  });

  tearDown(() {
    container.dispose();
  });
}