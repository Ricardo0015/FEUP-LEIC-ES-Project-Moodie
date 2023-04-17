import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/comment.dart';

class FirestoreService {
  final CollectionReference _dbMovies = FirebaseFirestore.instance.collection('movies');
  final CollectionReference _dbComments = FirebaseFirestore.instance.collection('comments');

  //stub function, will be changed once the imdb API is integrated
  void addMovieStub(String id){
    var movieStub = <String, dynamic>{
      "id": id,
    };
    _dbMovies.doc(id).set(movieStub).onError((error, stackTrace) => print("Couldn't add document. \n"));

    final movieDocRef = _dbMovies.doc("$id");
    print("$movieDocRef");
  }

  //stub function, will be changed once the imdb API is integrated
  void removeMovieStub(String id_){
    _dbMovies.doc(id_).delete().onError((error, stackTrace) => print("Couldn't delete document. \n"));
  }

  void addComment(String comment, int mood1, int mood2, int mood3, int mood4, int mood5, String movieID, String userID){
    final data ={"comment": comment, "mood1": mood1, "mood2": mood2, "mood3": mood3, "mood4": mood4, "mood5": mood5, "movieID": movieID, "userID": userID};
    _dbComments.add(data);
  }

  List<Comment> getComments(String movieID){
    List<Comment> commentList = [];
    _dbComments.where("movieID", isEqualTo: movieID).get().then(
        (querySnapshot) {
          for(var docSnapshot in querySnapshot.docs){
            var comment = docSnapshot.get('comment');
            var mood1 = docSnapshot.get('mood1');
            var mood2 = docSnapshot.get('mood2');
            var mood3 = docSnapshot.get('mood3');
            var mood4 = docSnapshot.get('mood4');
            var mood5 = docSnapshot.get('mood5');
            var movieID = docSnapshot.get('movieID');
            var userID = docSnapshot.get('userID');
            var id = docSnapshot.id;
            commentList.add(Comment(id, comment, mood1, mood2, mood3, mood4, mood5, movieID, userID));
          }
        },
      onError: (e) => print("Error completing: $e"),
    );
    return commentList;
  }

  List<Comment> getAllComments(){
    List<Comment> commentList = [];
    _dbComments.get().then(
          (querySnapshot) {
        for(var docSnapshot in querySnapshot.docs){
          var comment = docSnapshot.get('comment');
          var mood1 = docSnapshot.get('mood1');
          var mood2 = docSnapshot.get('mood2');
          var mood3 = docSnapshot.get('mood3');
          var mood4 = docSnapshot.get('mood4');
          var mood5 = docSnapshot.get('mood5');
          var movieID = docSnapshot.get('movieID');
          var userID = docSnapshot.get('userID');
          var id = docSnapshot.id;
          commentList.add(Comment(id, comment, mood1, mood2, mood3, mood4, mood5, movieID, userID));
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    return commentList;
  }
}