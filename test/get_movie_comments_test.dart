import 'package:flutter_test/flutter_test.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:mocktail/mocktail.dart';

class MockFirestoreService extends Mock implements FirestoreService {}

void main() {
  late MockFirestoreService fss;

  setUp(() {
    fss = MockFirestoreService();
  });

  group('Movie Comments', ()
  {
    test('GetMovieComments() is called', () async {
      when (() => fss.getMovieComments(50)).thenAnswer((_) async => [Comment("2", "good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40")]);
      await fss.getMovieComments(50);
      verify(() => fss.getMovieComments(50)).called(1);
    });

    test('Get movie comment', () async {
      when(() => fss.getMovieComments(30)).thenAnswer((_) async => [Comment("2", "Very good movie!", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40")]);
      List<Comment> comment = await fss.getMovieComments(30);
      expect(comment[0].getId(), "2");
      expect(comment[0].getComment(), "Very good movie!");
      expect(comment[0].getMovieId(), 7);
      expect(comment[0].getUserId(), "40");
      expect(comment[0].getMoods().length, 2);

    });
  });
}
