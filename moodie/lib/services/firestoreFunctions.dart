import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;
  void addMovieStub(int id){
    var movieStub = <String, dynamic>{
      "id": id,
      "mood1": 0,
      "mood2": 0,
      "mood3": 0,
      "mood4": 0,
      "mood5": 0
    };
    _db.collection("Movies").add(movieStub);

    final movieDocRef = _db.collection("Movies").doc("$id");
    print("$movieDocRef");
  }
}