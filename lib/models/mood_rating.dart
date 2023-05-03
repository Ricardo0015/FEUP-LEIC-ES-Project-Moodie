import 'dart:collection';

import 'package:moodie/models/mood.dart';

class MoodRating{
  late Mood _mood;
  late double _rating;

  MoodRating(Mood mood, double rating) {
    this._mood = mood;
    this._rating = rating;
  }

  double getRating() => _rating;

  Mood getMood() => _mood;

  void setRating(double value) {
    _rating = value;
  }
}