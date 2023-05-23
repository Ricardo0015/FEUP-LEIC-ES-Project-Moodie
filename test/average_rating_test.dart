import 'package:flutter_test/flutter_test.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/screens/movie.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/services/tmdb_service.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';

class MockTmdbService extends Mock implements TmdbService {}

class MockFirestoreService extends Mock implements FirestoreService {}

void main() {
  group('Movie screen tests', () {
    List<MoodRating> moods = [];
    MockTmdbService tmdb = MockTmdbService();
    MockFirestoreService fss = MockFirestoreService();
    double averagerating = 0.0;
    List<double> ratings = [];

    test('Displays average ratings for each mood', () async {
      // Create a mock list of MoodRating
      var comment = Comment("1", "Very good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 1.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 2.0),
      ], 7, "40");
      var comment1 = Comment("2", "Good", [
        MoodRating(Mood('Mood1', 0xFF000000, 0xFF444444, 0xFF888888), 6.0),
        MoodRating(Mood('Mood2', 0xFF000000, 0xFF444474, 0xFF892888), 4.0),
      ], 7, "40");

      List<MoodRating> moods = [];
      moods.addAll(comment.getMoods());
      moods.addAll(comment1.getMoods());

      Map<String, List<double>> moodRatingsMap = {};

      for (var moodRating in moods) {
        String moodName = moodRating.getMood().getMoodName();
        double rating = moodRating.getRating();

        if (moodRatingsMap.containsKey(moodName)) {
          moodRatingsMap[moodName]?.add(rating);
        } else {
          moodRatingsMap[moodName] = [rating];
        }
      }

      Map<String, double> averageRatingsMap = {};

      for (var entry in moodRatingsMap.entries) {
        String moodName = entry.key;
        List<double> ratings = entry.value;

        double sum = ratings.reduce((value, element) => value + element);
        double average = sum / ratings.length;

        averageRatingsMap[moodName] = average;
      }

      expect(averageRatingsMap['Mood1'], 3.5);
      expect(averageRatingsMap['Mood2'], 3.0);
    });
  });
}