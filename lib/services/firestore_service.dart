import 'dart:html';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/comment.dart';

class FirestoreService {
  final CollectionReference _dbMovies = FirebaseFirestore.instance.collection('movies');
  final CollectionReference _dbComments = FirebaseFirestore.instance.collection('comments');

  //stub function, will be changed once the imdb API is integrated
  void addMovieStub(int id){
    var movieStub = <String, dynamic>{
      "id": id,
    };

    _dbMovies.add(movieStub);


    final movieDocRef = _dbMovies.doc("$id");
    print("$movieDocRef");
  }

  //stub function, will be changed once the imdb API is integrated
  void removeMovieStub(int id_){
    _dbMovies.where('movieID_' == id_).get().then(
        (querySnapshot) {
          for(var docSnapshot in querySnapshot.docs){
            _dbMovies.doc(docSnapshot.id).delete();
          }
        }
    );
  }

  void addComment(String comment, int movieID, String userID){
    final data ={"comment": comment, "movieID": movieID, "userID": userID};
    _dbComments.add(data);
  }

  List<Comment> getMovieComments(String movieID){
    List<Comment> commentList = [];
    _dbComments.where("movieID", isEqualTo: movieID).get().then(
        (querySnapshot) {
          for(var docSnapshot in querySnapshot.docs){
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

  void getAllComments(){
    List<Comment> commentList = [];
    _dbComments.get().then(
          (querySnapshot) {
            print("Successfully completed");
            for(var docSnapshot in querySnapshot.docs) {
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
  }
}