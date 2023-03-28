import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

/*
  User _createUser(User user) {
    return user != null ? User(uid: uid)
  }

  Stream<User?> get user {
    return _auth.authStateChanges();
  }*/

  //Email/Password Sign-In
  Future<User?> loginEmailPassword(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return result.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
    } catch (e) {
      print(e.toString());
    }
    return null;
  }

//Email/Password Register

  dynamic registerEmailPassword(String email, String password) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'Enter a password at least 6 characters long';
      } else if (e.code == 'email-already-in-use') {
        return 'An account with that email already exists';
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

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
