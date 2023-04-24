import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:moodie/models/comment.dart';

class FirestoreService {
  final CollectionReference _dbMovies =
      FirebaseFirestore.instance.collection('movies');
  final CollectionReference _dbComments =
      FirebaseFirestore.instance.collection('comments');

  CollectionReference getDbMovies(){return _dbMovies;}
  CollectionReference getDbComments(){return _dbComments;}

  void addMovie(int movieId) {
    Map movieStub = <String, dynamic>{
      "id": movieId,
    };

    _dbMovies.add(movieStub);
  }

  void removeMovie(int movieId) async {
    await _dbMovies.where('movieID', isEqualTo: movieId).get().then((querySnapshot) {
      for (var docSnapshot in querySnapshot.docs) {
        _dbMovies.doc(docSnapshot.id).delete();
      }
    });
  }

  void addComment(String comment, int movieID, String userID, int mood1, int mood2, int mood3, int mood4, int mood5) async {
    final data = {"comment": comment, "movieID": movieID, "userID": userID, "mood1": mood1, "mood2": mood2, "mood3": mood3, "mood4": mood4, "mood5": mood5};
    _dbComments.add(data);

    final docRef = _dbMovies.doc(movieID.toString());
    docRef.get().then(
        (DocumentSnapshot doc) {
          int mood1Sum = doc.get('mood1Sum');
          int mood2Sum = doc.get('mood2Sum');
          int mood3Sum = doc.get('mood3Sum');
          int mood4Sum = doc.get('mood4Sum');
          int mood5Sum = doc.get('mood5Sum');

          mood1Sum += mood1;
          mood2Sum += mood2;
          mood3Sum += mood3;
          mood4Sum += mood4;
          mood5Sum += mood5;

          _dbMovies.doc(movieID.toString()).set({"mood1Sum": mood1Sum, "mood2Sum": mood2Sum, "mood3Sum": mood3Sum, "mood4Sum": mood4Sum, "mood5Sum": mood5Sum});
        }, onError: (e) => print("Error completing: $e"),
    );
  }

  void deleteComment(Comment comment){
    _dbComments.doc(comment.getID()).delete();

    final docRef = _dbMovies.doc(comment.getMovieID().toString());
    docRef.get().then(
        (DocumentSnapshot doc) {
          int mood1Sum = doc.get('mood1Sum');
          int mood2Sum = doc.get('mood2Sum');
          int mood3Sum = doc.get('mood3Sum');
          int mood4Sum = doc.get('mood4Sum');
          int mood5Sum = doc.get('mood5Sum');

          mood1Sum -= comment.getMoods()[0];
          mood2Sum -= comment.getMoods()[1];
          mood3Sum -= comment.getMoods()[2];
          mood4Sum -= comment.getMoods()[3];
          mood5Sum -= comment.getMoods()[4];

          _dbMovies.doc(comment.getMovieID.toString()).set({"mood1Sum": mood1Sum, "mood2Sum": mood2Sum, "mood3Sum": mood3Sum, "mood4Sum": mood4Sum, "mood5Sum": mood5Sum});
        }, onError: (e) => print("Error completing: $e"),
    );
  }

  Future<List<Comment>> getMovieComments(int movieId) async {
    List<Comment> commentList = [];
    await _dbComments.where("movieID", isEqualTo: movieId).get().then(
      (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          String comment = docSnapshot.get('comment');
          int movieID = docSnapshot.get('movieID');
          String userID = docSnapshot.get('userID');
          int mood1 = docSnapshot.get('mood1');
          int mood2 = docSnapshot.get('mood2');
          int mood3 = docSnapshot.get('mood3');
          int mood4 = docSnapshot.get('mood4');
          int mood5 = docSnapshot.get('mood5');
          String id = docSnapshot.id;
          commentList.add(Comment(id, comment, mood1, mood2, mood3, mood4, mood5, movieID, userID));
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    return commentList;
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
