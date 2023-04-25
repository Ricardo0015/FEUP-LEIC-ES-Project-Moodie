import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:moodie/common/header.dart';
import 'package:moodie/common/search_bar.dart';
import 'package:provider/provider.dart';
import 'package:moodie/services/authentication/auth_service.dart';
import 'package:moodie/services/tmdb_service.dart';
import 'package:moodie/services/firestore_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final AuthService _auth = AuthService();
  final TmdbService _tmdb = TmdbService();
  final FirestoreService _fss = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key("Homepage"),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(112, 29, 83, 1),
              Color.fromRGBO(30, 30, 30, 1)
            ]),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const Header(includeBackButton: false),
        body: Column(
          children: <Widget>[
            SearchBar(auth: _auth, tmdb: _tmdb, fss: _fss),
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 5.0),
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.0),
                  color: const Color.fromRGBO(112, 29, 83, 1),
                ),
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 15.0, bottom: 15.0),
                      child: Text(
                        'SUGGESTED MOVIES',
                        style: TextStyle(
                          fontFamily: 'Josefin Sans',
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                      child: Container(
                        alignment: const Alignment(1.1, 1.0),
                        height: MediaQuery.of(context).size.height * 0.2,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/mazeRunner.jpeg'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Container(
                          padding:
                              const EdgeInsets.fromLTRB(10.0, 5.0, 10.0, 5.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.0),
                            color: const Color.fromRGBO(207, 185, 66, 1),
                          ),
                          child: const Text(
                            'The Maze Runner',
                            style: TextStyle(
                              fontFamily: 'Josefin Sans',
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Color.fromRGBO(112, 29, 83, 1),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                      child: Container(
                        alignment: const Alignment(1.1, 1.0),
                        height: MediaQuery.of(context).size.height * 0.2,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/mazeRunner.jpeg'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Container(
                          padding:
                              const EdgeInsets.fromLTRB(10.0, 5.0, 10.0, 5.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.0),
                            color: const Color.fromRGBO(207, 185, 66, 1),
                          ),
                          child: const Text(
                            'The Maze Runner',
                            style: TextStyle(
                              fontFamily: 'Josefin Sans',
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Color.fromRGBO(112, 29, 83, 1),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Expanded(
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  '©2LEIC13T2',
                  style: TextStyle(
                    color: Color.fromRGBO(207, 185, 66, 1),
                    fontFamily: 'Josefin Sans',
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

// This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return StreamProvider<User?>.value(
      initialData: null,
      value: AuthService().user,
      child: MaterialApp(
          title: 'Moodie',
          theme: ThemeData(
// This is the theme of your application.
//
// Try running your application with "flutter run". You'll see the
// application has a blue toolbar. Then, without quitting the app, try
// changing the primarySwatch below to Colors.green and then invoke
// "hot reload" (press "r" in the console where you ran "flutter run",
// or simply save your changes to "hot reload" in a Flutter IDE).
// Notice that the counter didn't reset back to zero; the application
// is not restarted.
            primarySwatch: Colors.deepPurple,
          ),
          home: Homepage()),
    );
  }
}
