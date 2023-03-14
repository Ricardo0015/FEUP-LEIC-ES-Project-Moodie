import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
/*
  User _createUser(User user) {
    return user != null ? User(uid: uid)
  }

  Stream<User?> get user {
    return _auth.authStateChanges();
  }

  //Email/Password Sign-In
  Future<User> signInEmail() async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      User user = result.user;
      return user;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }
*/
//Email/Password Register

//Sign Out
  Future signOut() async {
    try {
      return await _auth.signOut();
    } catch (e) {
      print(e.toString());
      return null;
    }
  }
}
