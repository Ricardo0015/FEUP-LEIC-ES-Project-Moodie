import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_gravatar/flutter_gravatar.dart';
import 'package:moodie/services/firestore_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _fss = FirestoreService();

  //Auth Change user stream
  Stream<User?> get user {
    return _auth.userChanges();
  }

  bool isLoggedIn() {
    return _auth.currentUser != null;
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }

  String? getCurrentUid() {
    return _auth.currentUser?.uid;
  }

  String? getCurrentDisplayName() {
    return _auth.currentUser?.displayName;
  }

  //Email/Password Sign-In
  dynamic logInEmailPassword(String email, String password) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      print("Logging in");
      print(credential.user);
      return credential.user;
    } on FirebaseAuthException catch (e) {
      print("Firebase exception");
      print(e.code);
      if (e.code == 'invalid-email') {
        return 'Enter a valid email address';
      } else if (e.code == 'wrong-password') {
        return 'Wrong password provided for user';
      } else if (e.code == 'user-not-found') {
        return 'No user was found for the specified email';
      }
    } catch (e) {
      print("Error!");
      print(e);
      print(e.toString());
    }
    return null;
  }

//Email/Password Register

  dynamic registerEmailPassword(
      String username, String email, String password) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      await credential.user?.updateDisplayName(username);
      _fss.addUser(_auth.currentUser!.uid, email, username);
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'Enter a password at least 6 characters long';
      } else if (e.code == 'email-already-in-use') {
        return 'An account with that email already exists';
      } else if (e.code == 'invalid-email') {
        return 'Enter a valid email address';
      }
    } catch (e) {
      print(e.toString());
    }
    return null;
  }

//Sign Out
  Future logOut() async {
    try {
      print('Logging out');
      return await _auth.signOut();
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  String getProfileImage(int size) {
    if (_auth.currentUser == null) {
      return 'https://cdn.iconscout.com/icon/free/png-256/free-avatar-370-456322.png?f=webp';
    } else {
      return Gravatar(_auth.currentUser!.email!).imageUrl(
          size: size,
          defaultImage: Uri.encodeFull(
              'https://cdn.iconscout.com/icon/free/png-256/free-avatar-370-456322.png?f=webp'));
    }
  }

  String getProfileImageWithEmail(int size, String? email) {
    if(email == null) return 'https://cdn.iconscout.com/icon/free/png-256/free-avatar-370-456322.png?f=webp';
    return Gravatar(email).imageUrl(
        size: size,
        defaultImage: Uri.encodeFull(
            'https://cdn.iconscout.com/icon/free/png-256/free-avatar-370-456322.png?f=webp'));
  }

  Future<String> getProfileImageWithUID(int size, String uid) async {
    String? email = await _fss.getUserEmail(uid);
    if (email == null) {
      return 'https://cdn.iconscout.com/icon/free/png-256/free-avatar-370-456322.png?f=webp';
    }
    return Gravatar(email).imageUrl(
        size: size,
        defaultImage: Uri.encodeFull(
            'https://cdn.iconscout.com/icon/free/png-256/free-avatar-370-456322.png?f=webp'));
  }
}
