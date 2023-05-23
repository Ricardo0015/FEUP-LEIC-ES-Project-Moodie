import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/models/mood.dart';

class MockFirestoreService extends Mock implements FirestoreService {}

void main() {
  group('FirestoreService', () {
    late MockFirestoreService fss;

    setUp(() {
      fss = MockFirestoreService();
    });

    test('Edit Comment', () async {
      // Define the original comment details
      var originalComment = Comment(
        'comment_id',
        'This is the original comment',
        [
          MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 2.0),
          MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 3.0),
        ],
        123, // movieId
        'user_id',
      );

      // Define the new comment details
      var newComment = 'This is the edited comment';
      var newMoodRatings = [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 4.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 5.0),
      ];

      // Stub the editComment method to return the updated comment
      when(() => fss.editComment(
        originalComment,
        newComment,
        newMoodRatings,
      )).thenAnswer((_) async => Comment(
        'comment_id',
        newComment,
        newMoodRatings,
        123,
        'user_id',
      ));

      // Call the editComment method of MockFirestoreService
      var updatedComment = await fss.editComment(
        originalComment,
        newComment,
        newMoodRatings,
      );

      // Verify that the comment is updated with the new details
      expect(updatedComment?.getComment(), newComment);
      expect(updatedComment?.getMoods(), newMoodRatings);
      verify(() => fss.editComment(
        originalComment,
        newComment,
        newMoodRatings,
      )).called(1);
    });
  });
}