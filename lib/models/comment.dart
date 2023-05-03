import 'package:moodie/models/mood_rating.dart';

class Comment {
  late String _id;
  late String _comment;
  late List<MoodRating> _moodRatings;
  late int _movieId;
  late String _userId;

  Comment(String id, String comment, List<MoodRating> moods, int movieId,
      String userId) {
    this._id = id;
    this._comment = comment;
    this._moodRatings = moods;
    this._movieId = movieId;
    this._userId = userId;
  }

  String getId() {
    return _id;
  }

  String getComment() {
    return _comment;
  }

  List<MoodRating> getMoods() {
    return _moodRatings
      ..sort((b, a) => (a.getRating().compareTo(b.getRating())));
  }

  int getMovieId() {
    return _movieId;
  }

  String getUserId() {
    return _userId;
  }

  void printCommentInfo() {
    print('$_id \n $_comment \n $_movieId \n $_userId \n');
  }
}
