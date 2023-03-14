import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:moodie/screens/authentication/login.dart';

import 'firebase_options.dart';

Future<void> main() async {
  runApp(const MyApp());
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

// This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
      home: const Homepage(),
    );
  }
}

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        //extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          toolbarHeight: 90,
          flexibleSpace: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const Icon(
                  Icons.more_horiz,
                  color: Colors.white,
                  size: 40,
                  semanticLabel:
                      'Three horizontal dots, indicating more options available',
                ),
                Text(
                  'Moodie',
                  style: TextStyle(
                      shadows: [
                        Shadow(
                            color: Colors.black.withOpacity(0.3),
                            offset: const Offset(2, 1),
                            blurRadius: 15),
                      ],
                      color: const Color.fromRGBO(207, 184, 66, 1),
                      fontFamily: 'Leckerli One',
                      fontSize: 64,
                      fontWeight: FontWeight.normal,
                      height: 1),
                ),
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3.0),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    iconSize: 20,
                    padding: EdgeInsets.zero,
                    icon: Image.asset('./assets/images/avatar.png'),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const Login() /*TODO ProfileScreen*/),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        body: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 10.0),
              child: SizedBox(
                height: 40,
                child: TextField(
                  /*TODO controller:,*/
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.only(top: 5.0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        width: 0,
                        style: BorderStyle.none,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Search',
                    hintStyle: const TextStyle(
                      color: Color.fromRGBO(112, 29, 83, 1),
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: Color.fromRGBO(112, 29, 83, 1),
                      ),
                      onPressed: /*TODO: Search screen (https://flutterassets.com/search-bar-in-flutter/)*/
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Homepage()),
                        );
                      },
                    ),
                    prefixIcon: IconButton(
                      icon: const Icon(
                        Icons.search,
                        color: Color.fromRGBO(112, 29, 83, 1),
                      ),
                      onPressed: /*TODO: Search screen (https://flutterassets.com/search-bar-in-flutter/)*/
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Homepage()),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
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
    return MaterialApp(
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
      home: const Homepage(),
    );
  }
}
