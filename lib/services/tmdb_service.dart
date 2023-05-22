import 'package:tmdb_api/tmdb_api.dart';

class TmdbService {
  static const String apiKey = '652e669e27d3194e4697e41bfbf91c64';
  static const String readAccessToken =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI2NTJlNjY5ZTI3ZDMxOTRlNDY5N2U0MWJmYmY5MWM2NCIsInN1YiI6IjY0MmI5Yzk4YTNlNGJhMzI0OGQ4N2U2MSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.QWVaw5MEsD6NYk50SB6u0GT-PQrQoGvNOIDnCiY9Y6g';

  final TMDB tmdb;

  TmdbService()
      : tmdb = TMDB(ApiKeys(apiKey, readAccessToken),
            logConfig: const ConfigLogger(
              showLogs: true,
              showErrorLogs: true,
            ),
            defaultLanguage: 'en-US');

  Future<Map> getTrendingMovies() async {
    return await tmdb.v3.trending
        .getTrending(mediaType: MediaType.movie, timeWindow: TimeWindow.day);
  }

  Future<Map> getMovie(String query, int page) async {
    return await tmdb.v3.search.queryMovies(query, page: page);
  }

  Future<Map> getMovieDetails(int movieId) async {
    return await tmdb.v3.movies.getDetails(movieId);
  }

  Future<String> getMoviePoster(int movieId) async {
    Map movieDetails = await (getMovieDetails(movieId));
    return 'https://image.tmdb.org/t/p/w500${movieDetails['poster_path']}';
  }

  Future<String> getMovieBackdrop(int movieId) async {
    Map movieDetails = await (getMovieDetails(movieId));
    return 'https://image.tmdb.org/t/p/w500${movieDetails['backdrop_path']}';
  }

  String buildPosterUrl(String posterPath) {
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  String buildBackdropUrl(String backdropPath) {
    return 'https://image.tmdb.org/t/p/w500$backdropPath';
  }
}
