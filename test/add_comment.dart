//to test this unit test, put this in file widget_test.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter/material.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/main.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/screens/movie.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/services/authentication/auth_service.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:moodie/firebase_options.dart';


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
