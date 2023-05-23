import 'package:moodie/models/mood_rating.dart';

class Comment {
  late String _id;
  late String _comment;
  late List<MoodRating> _moodRatings;
  late int _movieId;
  late String _userId;

  Comment(String id, String comment, List<MoodRating> moods, int movieId,
      String userId) {
    _id = id;
    _comment = comment;
    _moodRatings = moods;
    _movieId = movieId;
    _userId = userId;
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

  List<MoodRating> getMoodsCopy() {
    List<MoodRating> result = [];
    for (var element in _moodRatings) {
      result.add(MoodRating(element.getMood(), element.getRating()));
    }
    return result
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
