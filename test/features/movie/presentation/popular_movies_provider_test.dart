import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_show/core/utils/custom_exception.dart';
import 'package:my_show/features/movie/domain/entities/trending_movie_entity.dart';
import 'package:my_show/features/movie/domain/usecases/popular_movies_usecase.dart';
import 'package:my_show/features/movie/presentation/provider/popular_movies_provider.dart';

class MockPopularMoviesUsecase extends Mock implements PopularMoviesUsecase {}
void main() {
  late MockPopularMoviesUsecase mockPopularMoviesUsecase;
  late ProviderContainer container;

  setUp(() {
    mockPopularMoviesUsecase = MockPopularMoviesUsecase();
    container = ProviderContainer.test(
      retry: (retryCount, error) => null,
      overrides: [
        popularMovieUseCaseProvider.overrideWithValue(mockPopularMoviesUsecase)
      ]
    );
  });

  group(('ko test'), (){
    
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
      when(() => mockPopularMoviesUsecase.popularMovies()).thenAnswer((_) async => Right(fakeTrendingMovieEntity));
      final data = await container.read(popularMoviesProvider.future);
      expect(data.result.first.title, 'Inception');
    });


    test('failed test case', () async {
      final fakeCustomException = CustomFailureException(message: 'No internet connection');
      when(() => mockPopularMoviesUsecase.popularMovies()).thenAnswer((_) async => Left(fakeCustomException));
      await expectLater(container.read(popularMoviesProvider.future), throwsA(same(fakeCustomException)));
    });
  });

  tearDown(() {
    container.dispose();
  });
}