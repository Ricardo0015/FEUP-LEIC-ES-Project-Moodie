import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/screens/movie.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/services/tmdb_service.dart';

class MockTmdbService extends Mock implements TmdbService {}

class MockFirestoreService extends Mock implements FirestoreService {}

void main() {
  group('Movie', () {
    late MockFirestoreService fss;
    late MockTmdbService tmdb;
    late Movie movie;
    const int movieId = 123;

    setUp(() {
      fss = MockFirestoreService();
      tmdb = MockTmdbService();
      movie = Movie(id: movieId, tmdb: tmdb, fss: fss);
    });

    test('Length of movie comments should be correct', () async {
      // Mock the behavior of getMovieComments to return a list of comments
      final List<Comment> comments = [
        Comment('1', 'Comment 1', [], 40, "4"),
        Comment('2', 'Comment 2', [], 40, "5"),
        Comment('3', 'Comment 3', [], 40, "6"),
      ];
      when(() => fss.getMovieComments(movieId)).thenAnswer((_) async => comments);

      // Get the length of movie comments
      final List<Comment> movieComments = await movie.fss.getMovieComments(movieId);

      // Verify that the length of movie comments is correct
      expect(movieComments.length, comments.length);
    });
  });
}
