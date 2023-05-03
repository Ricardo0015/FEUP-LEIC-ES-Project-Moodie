//to test this unit test, put this in file widget_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/models/mood_rating.dart';



void main() async {
  group('Comment', () {
    test('Comment ID should be "1"', () {
      var comment = Comment("1", "Very good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40");
      expect(comment.getId(), "1");
    });
    test('Comment text should be "Very good"', () {
      var comment = Comment("1", "Very good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40");
      expect(comment.getComment(), "Very good");
    });
    test('Comment movieID should be 7"', () {
      var comment = Comment("1", "Very good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40");
      expect(comment.getMovieId(), 7);
    });
    test('Comment userID should be "40"', () {
      var comment = Comment("1", "Very good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40");
      expect(comment.getUserId(), "40");
    });
  });
}
