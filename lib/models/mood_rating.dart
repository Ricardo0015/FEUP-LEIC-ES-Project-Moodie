import 'package:moodie/models/mood.dart';

class MoodRating{
  late Mood _mood;
  late String _commentId;
  late double _rating;

  MoodRating(Mood mood, String commentId, double rating) {
    this._commentId = commentId;
    this._mood = mood;
    this._rating = rating;
  }

  double getRating() => _rating;

  String getCommentId() => _commentId;

  Mood getMood() => _mood;
}