class MoodRating{
  late String _mood;
  late String _commentId;
  late double _rating;

  MoodRating(String mood, String commentId, double rating) {
    this._commentId = commentId;
    this._mood = mood;
    this._rating = rating;
  }

  double get rating => _rating;

  String get commentId => _commentId;

  String get mood => _mood;
}