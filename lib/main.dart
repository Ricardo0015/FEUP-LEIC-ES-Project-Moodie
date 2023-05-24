import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:moodie/common/header.dart';
import 'package:moodie/common/search_bar.dart';
import 'package:moodie/screens/movie.dart';
import 'package:moodie/screens/search_results.dart';
import 'package:moodie/services/authentication/auth_service.dart';
import 'package:moodie/services/tmdb_service.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'package:moodie/globals.dart' as globals;
import 'package:moodie/common/loadingpage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class Homepage extends StatefulWidget {
  const Homepage({Key? key}) : super(key: key);

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final TmdbService _tmdb = TmdbService();
  final FirestoreService _fss = FirestoreService();
  List _listMovies = [];
  bool _loading = true;

  void loadMovies() async {
    List result = (await _tmdb.getTrendingMovies())['results'];
    setState(() {
      _listMovies = result;
      _loading = false;
    });
    for (var element in _listMovies) {
      print(element.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    loadMovies();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const LoadingPage();
    } else {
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
          body: ListView(
            children: <Widget>[
              SearchBar(tmdb: _tmdb, fss: _fss),
              Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 5.0),
                child: Container(
                  alignment: Alignment.center,
                  height: MediaQuery.of(context).size.height * 0.57,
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
                          'TRENDING MOVIES',
                          style: TextStyle(
                            fontFamily: 'Josefin Sans',
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 24,
                          ),
                        ),
                      ),
                      Expanded(
                        child: CupertinoScrollbar(
                          child: ListView.builder(
                            itemCount: 10,
                            itemBuilder: (BuildContext context, index) {
                              return InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Movie(
                                            id: _listMovies[index]['id'],
                                            tmdb: _tmdb,
                                            fss: _fss)),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: 15.0, bottom: 15.0),
                                  child: Container(
                                    alignment: const Alignment(1.0, 1.1),
                                    height: MediaQuery.of(context).size.height *
                                        0.2,
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(10.0),
                                          topRight: Radius.circular(10.0),
                                          bottomLeft: Radius.circular(10.0),
                                          bottomRight: Radius.circular(5.0)),
                                      image: DecorationImage(
                                        image: _listMovies[index]
                                                    ['backdrop_path'] ==
                                                null
                                            ? const AssetImage(
                                                    'assets/images/noPreview.jpg')
                                                as ImageProvider<Object>
                                            : NetworkImage(
                                                'https://image.tmdb.org/t/p/w500${_listMovies[index]['backdrop_path']}'),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.fromLTRB(
                                          10.0, 5.0, 10.0, 5.0),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(30.0),
                                        color: const Color.fromRGBO(
                                            207, 185, 66, 1),
                                      ),
                                      child: Text(
                                        '${_listMovies[index]['title']}',
                                        style: const TextStyle(
                                          fontFamily: 'Josefin Sans',
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                          color: Color.fromRGBO(112, 29, 83, 1),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 5.0),
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.0),
                    color: const Color.fromRGBO(112, 29, 83, 1),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 1.5, bottom: 0.5),
                        child: Column(
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(bottom: 8.0),
                              child: Text(
                                'SEARCH BY MOOD',
                                style: TextStyle(
                                  fontFamily: 'Josefin Sans',
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 24,
                                ),
                              ),
                            ),
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 7, // gap between adjacent chips
                              runSpacing: 7.0, // gap between lines
                              children: List.generate(
                                5,
                                (index) {
                                  return InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => SearchResults(
                                                queryInput: "",
                                                tmdb: _tmdb,
                                                fss: _fss,
                                                filter: globals.moods[index])),
                                      );
                                    },
                                    child: UnconstrainedBox(
                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.21,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15.0),
                                          color:
                                              Color.fromRGBO(146, 56, 114, 1),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(
                                            globals.moods[index].getMoodName(),
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontFamily: 'Josefin Sans',
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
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
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, User? user});

// This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return StreamProvider<User?>.value(
        initialData: null,
        value: AuthService().user,
        child: MaterialApp(
            title: 'Moodie',
            debugShowCheckedModeBanner: false,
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
            home: const Homepage()));
  }
}
