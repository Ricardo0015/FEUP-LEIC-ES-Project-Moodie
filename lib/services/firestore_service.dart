import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/globals.dart' as globals;
import 'package:moodie/services/tmdb_service.dart';

class FirestoreService {
  final CollectionReference _dbMovies =
      FirebaseFirestore.instance.collection('movies');
  final CollectionReference _dbComments =
      FirebaseFirestore.instance.collection('comments');
  final CollectionReference _dbUsers = FirebaseFirestore.instance.collection("users");

  CollectionReference getDbMovies() {
    return _dbMovies;
  }

  CollectionReference getDbComments() {
    return _dbComments;
  }

  void addUser(String uid, String email, String displayName){
    final data = {'email': email, 'displayName': displayName};
    _dbUsers.doc(uid).set(data);
  }

  Future<String?> getUserEmail(String uid) async{
    return await _dbUsers.doc(uid).get().then(
          (DocumentSnapshot doc) {
            print("test print 2");
        Map<String, dynamic> values = doc.data() as Map<String, dynamic>;
        print(doc.exists);
        print(doc);
        return values['email'];
      }, onError: (e) => print("Error getting document: $e"),
    );
  }

  void addMovie(int movieId, List<Mood> moods) {
    Map movieStub = <String, dynamic>{};

    for (var m in moods) {
      movieStub[m.getMoodName()] = 0.0;
    }
    _dbMovies.doc(movieId.toString()).set(movieStub);
  }

  void removeMovie(int movieId) async {
    await _dbMovies
        .where('movieId', isEqualTo: movieId)
        .get()
        .then((querySnapshot) {
      for (var docSnapshot in querySnapshot.docs) {
        _dbMovies.doc(docSnapshot.id).delete();
      }
    });
  }

  void addComment(String comment, int movieId, String userId,
      List<MoodRating> moodRatings) async {
    final data = {"comment": comment, "movieId": movieId, "userId": userId};

    for (var m in moodRatings) {
      data[m.getMood().getMoodName()] = m.getRating();
      _dbMovies.doc(movieId.toString()).update(
          {m.getMood().getMoodName(): FieldValue.increment(m.getRating())});
    }
    _dbComments.add(data);
  }

  Future<Comment?> editComment(Comment oldComment, String newComment,
      List<MoodRating> newRatings) async {
    final updatedComment = Comment(
      oldComment.getId(),
      newComment,
      newRatings,
      oldComment.getMovieId(),
      oldComment.getUserId(),
    );

    final refComment = _dbComments.doc(oldComment.getId());

    refComment.update({'comment': newComment});

    for (var m in newRatings) {
      refComment.update({m.getMood().getMoodName(): m.getRating()});
    }

    final refMovie = _dbMovies.doc(oldComment.getMovieId().toString());
    await refMovie.get().then(
      (DocumentSnapshot doc) {
        for (var m in newRatings) {
          double oldRating = oldComment
              .getMoods()
              .firstWhere((mood) =>
                  mood.getMood().getMoodName() == m.getMood().getMoodName())
              .getRating();

          refMovie.update({
            m.getMood().getMoodName():
                doc.get(m.getMood().getMoodName()) + m.getRating() - oldRating,
          });
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    return updatedComment;
  }

  void deleteComment(Comment comment) {
    _dbComments.doc(comment.getId()).delete();

    final docRef = _dbMovies.doc(comment.getMovieId().toString());
    docRef.get().then((DocumentSnapshot doc) {
      for (var m in comment.getMoods()) {
        _dbMovies.doc(comment.getMovieId().toString()).update(
            {m.getMood().getMoodName(): FieldValue.increment(-m.getRating())});
      }
    });
  }

  Future<List<Comment>> getMovieComments(int movieId) async {
    List<Comment> commentList = [];
    await _dbComments.where("movieId", isEqualTo: movieId).get().then(
      (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          List<MoodRating> moodRatings = [];
          Map<String, dynamic> values =
              docSnapshot.data() as Map<String, dynamic>;
          String comment = values['comment'];
          values.remove('comment');
          int movieId = values['movieId'];
          values.remove('movieId');
          String userId = values['userId'];
          values.remove('userId');

          for (var moodRating in values.entries) {
            Mood mood = globals.getMood(moodRating.key);
            MoodRating currentMoodRating = MoodRating(mood, moodRating.value);
            moodRatings.add(currentMoodRating);
          }

          commentList.add(
              Comment(docSnapshot.id, comment, moodRatings, movieId, userId));
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    return commentList;
  }

  Future<List<Comment>> getUserComments(String uId) async {
    List<Comment> commentList = [];
    await _dbComments.where("userId", isEqualTo: uId).get().then(
      (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          List<MoodRating> moodRatings = [];
          Map<String, dynamic> values =
              docSnapshot.data() as Map<String, dynamic>;
          String comment = values['comment'];
          values.remove('comment');
          int movieId = values['movieId'];
          values.remove('movieId');
          String userId = values['userId'];
          values.remove('userId');

          for (var moodRating in values.entries) {
            Mood mood = Mood(moodRating.key, 0, 0, 0);
            MoodRating currentMoodRating = MoodRating(mood, moodRating.value);
            moodRatings.add(currentMoodRating);
          }

          commentList.add(
              Comment(docSnapshot.id, comment, moodRatings, movieId, userId));
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    return commentList;
  }

  Future<bool> isMovieInDatabase(int movieId) async {
    bool exists = false;

    final docRef = _dbMovies.doc(movieId.toString());
    await docRef.get().then(
      (DocumentSnapshot doc) {
        exists = doc.exists;
      },
      onError: (e) => print("Error getting document: $e"),
    );
    return exists;
  }

  Future<List<MoodRating>> getMovieRatings(int movieId) async {
    List<MoodRating> moodRatings = [];
    if (!(await isMovieInDatabase(movieId))) return moodRatings;

    await _dbMovies.doc(movieId.toString()).get().then(
      (DocumentSnapshot doc) {
        final values = doc.data() as Map<String, dynamic>;

        for (var moodRating in values.entries) {
          Mood mood = globals.getMood(moodRating.key);
          MoodRating currentMoodRating;

          currentMoodRating = MoodRating(mood, moodRating.value);
          moodRatings.add(currentMoodRating);
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    return moodRatings;
  }

  Future<List<Mood>> getTopMoods(int movieId) async {
    List<MoodRating> moodRatings = (await getMovieRatings(movieId))
      ..sort((b, a) => a.getRating().compareTo(b.getRating()));

    List<Mood> result = [];
    double lastRating = -1;

    for (MoodRating m in moodRatings) {
      if ((result.isEmpty && m.getRating() != 0) ||
          m.getRating() == lastRating) {
        result.add(m.getMood());
        lastRating = m.getRating();
      }
    }

    return result;
  }

  Future<List<Map>> filterQueryByMoods(
      List<Mood> moods, List listMovies) async {
    List<Map> result = [];
    for (Map movieMap in listMovies) {
      List<Mood> topMoods = await getTopMoods(movieMap['id']);
      if (moods.every((item) => topMoods.contains(item))) {
        result.add(movieMap);
      }
    }
    return result;
  }

  Future<List<Map>> getMovieWithMoods(List<Mood> moods) async {
    List<Map> results = [];
    TmdbService tmdb = TmdbService();

    results = await _dbMovies.get().then(
      (querySnapshot) async {
        for (var docSnapshot in querySnapshot.docs) {
          List<Mood> topMoods = await getTopMoods(int.parse(docSnapshot.id));
          int movieId = int.parse(docSnapshot.id);
          if (moods.every((item) => topMoods.contains(item))) {
            Map map = await tmdb.getMovieDetails(int.parse(docSnapshot.id));
            results.add(map);
          }
        }
        return results;
      },
      onError: (e) => print("Error completing: $e"),
    );
    return results;
  }

  Future<String> getDisplayNameById(String uid) async {
    return await _dbUsers.doc(uid).get().then(
          (DocumentSnapshot doc) {
        final values = doc.data() as Map<String, dynamic>;
        return values['displayName'];
      },
      onError: (e) => print("Error completing: $e"),
    );
  }
}
