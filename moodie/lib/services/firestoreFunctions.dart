import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference _dbMovies = FirebaseFirestore.instance.collection('movies');


  void addMovieStub(int id){
    var movieStub = <String, dynamic>{
      "id": id,
    };
    _dbMovies.add(movieStub);

    final movieDocRef = _dbMovies.doc("$id");
    print("Fodasse");
    print("$movieDocRef");
  }

  void removeMovieStub(int id_){
    var docRef = _dbMovies.where('id', isEqualTo: 1);
    print(docRef.get().toString());
  }
}