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

    final movieDocRef = _dbMovies.doc("$movieId");
    print("$movieDocRef");
  }

  void removeMovie(int movieId) async {
    await _dbMovies.where('movieID', isEqualTo: movieId).get().then((querySnapshot) {
      for (var docSnapshot in querySnapshot.docs) {
        _dbMovies.doc(docSnapshot.id).delete();
      }
    });
  }

  void addComment(String comment, int movieID, String userID) {
    final data = {"comment": comment, "movieID": movieID, "userID": userID};
    _dbComments.add(data);
  }

  Future<List<Comment>> getMovieComments(int movieId) async {
    List<Comment> commentList = [];
    await _dbComments.where("movieID", isEqualTo: movieId).get().then(
      (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          String comment = docSnapshot.get('comment');
          int movieID = docSnapshot.get('movieID');
          String userID = docSnapshot.get('userID');
          String id = docSnapshot.id;
          commentList.add(Comment(id, comment, movieID, userID));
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
          String comment = docSnapshot.get('comment');
          int movieID = docSnapshot.get('movieID');
          String userID = docSnapshot.get('userID');
          String id = docSnapshot.id;
          commentList.add(Comment(id, comment, movieID, userID));
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    return commentList;
  }

  Future<List<Comment>> getAllComments() async {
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
}
