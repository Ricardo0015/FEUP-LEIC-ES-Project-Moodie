import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/services/firestore_service.dart';

class MockFirestoreService extends Mock implements FirestoreService {}

void main() {
  group('Comment', () {
    test('Delete Comment - Same User', () {
      final firestore = MockFirestoreService();
      final currentUserID = '40';

      var comment = Comment("2", "good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40");

      if (comment.getUserId() == currentUserID) {
        firestore.deleteComment(comment);
        verify(firestore.deleteComment(comment)).called(1);
      }
    });

    test('Delete Comment - Different User', () {
      final firestore = MockFirestoreService();
      final currentUserID = '39';

      var comment = Comment("1", "Very good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40");

      final canDeleteComment = comment.getUserId() == currentUserID;
      if (canDeleteComment == true) {
        firestore.deleteComment(comment);
        verifyNever(firestore.deleteComment(comment));
      }
    });
  });
}