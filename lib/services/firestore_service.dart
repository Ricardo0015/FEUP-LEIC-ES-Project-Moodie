import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/globals.dart' as globals;

class FirestoreService {
  final CollectionReference _dbMovies =
      FirebaseFirestore.instance.collection('movies');
  final CollectionReference _dbComments =
      FirebaseFirestore.instance.collection('comments');

  CollectionReference getDbMovies() {
    return _dbMovies;
  }

  CollectionReference getDbComments() {
    return _dbComments;
  }

  void addMovie(int movieId, List<Mood> moods) {
    Map movieStub = <String, dynamic>{
      "id": movieId,
    };
    for (var m in moods) {
      movieStub[m.getMoodName()] = 0;
    }
    _dbMovies.add(movieStub);
  }

  void removeMovie(int movieId) async {
    await _dbMovies
        .where('movieID', isEqualTo: movieId)
        .get()
        .then((querySnapshot) {
      for (var docSnapshot in querySnapshot.docs) {
        _dbMovies.doc(docSnapshot.id).delete();
      }
    });
  }

  void addComment(String comment, int movieID, String userID,
      List<MoodRating> moodRatings) async {
    final data = {"comment": comment, "movieID": movieID, "userID": userID};
    for (var m in moodRatings) {
      data[m.getMood().getMoodName()] = m.getRating();
    }
    _dbComments.add(data);

    await _dbMovies.where("id", isEqualTo: movieID).get().then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          for (var m in moodRatings) {
            _dbMovies.doc(movieID.toString()).set({
              m.getMood().getMoodName():
              docSnapshot.get(m.getMood().getMoodName()) + m.getRating(),
            });
          }
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
  }

  void editComment(Comment oldComment, String newComment, List<MoodRating> newRatings) async {
    final refComment = _dbComments.doc(oldComment.getID());

    refComment.update({'comment': newComment});

    for (var m in newRatings) {
        refComment.update({
          m.getMood().getMoodName(): m.getRating()
        });

    }

    final refMovie = _dbMovies.doc(oldComment.getMovieID().toString());
    await refMovie.get().then(
          (DocumentSnapshot doc) {
        for (var m in newRatings) {
          double oldRating = oldComment.getMoods().firstWhere((mood) => mood.getMood().getMoodName() == m.getMood().getMoodName()).getRating();

          refMovie.update({
            m.getMood().getMoodName():
            doc.get(m.getMood().getMoodName()) + m.getRating() - oldRating,
          });
        }
      },
      onError: (e) => print("Error completing: $e"),
    );


  }

  void deleteComment(Comment comment) {
    _dbComments.doc(comment.getID()).delete();

    final docRef = _dbMovies.doc(comment.getMovieID().toString());
    docRef.get().then(
      (DocumentSnapshot doc) {
        for (var m in comment.getMoods()) {
          _dbMovies.doc(comment.getMovieID().toString()).update({
            m.getMood().getMoodName():
                doc.get(m.getMood().getMoodName()) - m.getRating(),
          });
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
  }

  Future<List<Comment>> getMovieComments(int movieId) async {
    List<Comment> commentList = [];
    await _dbComments.where("movieID", isEqualTo: movieId).get().then(
      (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          List<MoodRating> moodRatings = [];
          Map<String, dynamic> values =
              docSnapshot.data() as Map<String, dynamic>;
          String comment = values['comment'];
          values.remove('comment');
          int movieId = values['movieID'];
          values.remove('movieID');
          String userId = values['userID'];
          values.remove('userID');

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

  Future<List<Comment>> getUserComments(String uID) async {
    List<Comment> commentList = [];
    await _dbComments.where("userID", isEqualTo: uID).get().then(
      (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          List<MoodRating> moodRatings = [];
          Map<String, dynamic> values =
              docSnapshot.data() as Map<String, dynamic>;
          String comment = values['comment'];
          values.remove('comment');
          int movieId = values['movieID'];
          values.remove('movieID');
          String userId = values['userID'];
          values.remove('userID');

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

  Future<List<MoodRating>> getMovieRatings(int movieId) async {
    List<MoodRating> moodRatings = [];

    await _dbMovies.where("movieID", isEqualTo: movieId).get().then(
      (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          Map<String, dynamic> values =
              docSnapshot.data() as Map<String, dynamic>;
          values.remove('movieID');

          for (var moodRating in values.entries) {
            Mood mood = globals.getMood(moodRating.key);
            MoodRating currentMoodRating = MoodRating(mood, moodRating.value);
            moodRatings.add(currentMoodRating);
          }
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    return moodRatings;
  }

/*  Future<List<Comment>> getAllComments() async {
    List<Comment> commentList = [];
    await _dbComments.get().then(
      (querySnapshot) {
        print("Successfully completed");
        for (var docSnapshot in querySnapshot.docs) {
          String comment = docSnapshot.get('comment');
          print('$comment \n');
          int movieID = docSnapshot.get('movieID');
          print('Movie ID => $movieID \n');
          String userID = docSnapshot.get('userID');
          print('User ID => $userID \n');
          String id = docSnapshot.id;
          print('ID => $id \n');

          commentList.add(Comment(id, comment, movieID, userID));
          print('List Length => ${commentList.length}');
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    return commentList;
  }
  */
}
