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

  group('User Comments', ()
  {
    test('GetUserComments() is called', () async {
      when (() => fss.getUserComments('40')).thenAnswer((_) async => [Comment("2", "good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40")]);
      await fss.getUserComments('40');
      verify(() => fss.getUserComments('40')).called(1);
    });

    test('Get user comments', () async {
      when(() => fss.getUserComments('40')).thenAnswer((_) async => []);
      List<Comment> comment = await fss.getUserComments('40');
      expect(comment, []);
    });

    test('Get user comments 2', () async {
      when(() => fss.getUserComments('40')).thenAnswer((_) async => [Comment("2", "good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40")]);
      List<Comment> comment = await fss.getUserComments('40');
      expect(comment[0].getId(), "2");
      expect(comment[0].getComment(), "good");
      expect(comment[0].getMovieId(), 7);
      expect(comment[0].getUserId(), "40");
      expect(comment[0].getMoods().length, 2);
    });
  });
}
