import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// ...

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
      home: Homepage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

// This widget is the home page of your application. It is stateful, meaning
// that it has a State object (defined below) that contains fields that affect
// how it looks.

// This class is the configuration for the state. It holds the values (in this
// case the title) provided by the parent (in this case the App widget) and
// used by the build method of the State. Fields in a Widget subclass are
// always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
// This call to setState tells the Flutter framework that something has
// changed in this State, which causes it to rerun the build method below
// so that the display can reflect the updated values. If we changed
// _counter without calling setState(), then the build method would not be
// called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
// This method is rerun every time setState is called, for instance as done
// by the _incrementCounter method above.
//
// The Flutter framework has been optimized to make rerunning build methods
// fast, so that you can just rebuild anything that needs updating rather
// than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
// Here we take the value from the MyHomePage object that was created by
// the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
// Center is a layout widget. It takes a single child and positions it
// in the middle of the parent.

        child: Column(
// Column is also a layout widget. It takes a list of children and
// arranges them vertically. By default, it sizes itself to fit its
// children horizontally, and tries to be as tall as its parent.
//
// Invoke "debug painting" (press "p" in the console, choose the
// "Toggle Debug Paint" action from the Flutter Inspector in Android
// Studio, or the "Toggle Debug Paint" command in Visual Studio Code)
// to see the wireframe for each widget.
//
// Column has various properties to control how it sizes itself and
// how it positions its children. Here we use mainAxisAlignment to
// center the children vertically; the main axis here is the vertical
// axis because Columns are vertical (the cross axis would be
// horizontal).
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class Homepage extends StatelessWidget {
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
                                Homepage() /*TODO ProfileScreen*/),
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
                          MaterialPageRoute(builder: (context) => Homepage()),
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
                          MaterialPageRoute(builder: (context) => Homepage()),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 5.0),
              child: Container(
                height: 360,
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(146, 56, 114, 1.0),
                  borderRadius: BorderRadius.all(
                    Radius.circular(30.0),
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    const Padding(
                      padding: EdgeInsets.fromLTRB(45.0, 20.0, 45.0, 5.0),
                      child: Text(
                        'SUGGESTED MOVIES',
                        style: TextStyle(
                          fontFamily: 'Josefin Sans',
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Image.asset('assets/images/mazeRunner.jpeg'),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class Homepage2Widget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
// Figma Flutter Generator Homepage2Widget - FRAME
    return Container(
        width: 360,
        height: 800,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment(6.123234262925839e-17, 1),
              end: Alignment(-1, 6.123234262925839e-17),
              colors: [
                Color.fromRGBO(112, 29, 83, 1),
                Color.fromRGBO(30, 30, 30, 1)
              ]),
        ),
        child: Stack(children: <Widget>[
          Positioned(
              top: 132,
              left: 22.000015258789062,
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                  color: Color.fromRGBO(112, 29, 83, 1),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 17, vertical: 11),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                        width: 19,
                        height: 19,
                        decoration: const BoxDecoration(),
                        child: Stack(children: <Widget>[
                          Positioned(
                              top: 2.375,
                              left: 2.375,
                              child: SvgPicture.asset(
                                  'assets/images/vector.svg',
                                  semanticsLabel: 'vector')),
                          Positioned(
                              top: 13.181249618530273,
                              left: 13.181249618530273,
                              child: SvgPicture.asset(
                                  'assets/images/vector.svg',
                                  semanticsLabel: 'vector')),
                        ])),
                  ],
                ),
              )),
          const Positioned(
              top: 41.32063293457031,
              left: 36.56260681152344,
              child: Text(
                'Moodie',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Color.fromRGBO(207, 184, 66, 1),
                    fontFamily: 'Leckerli One',
                    fontSize: 64,
                    letterSpacing:
                        0 /*percentages not used in flutter. defaulting to zero*/,
                    fontWeight: FontWeight.normal,
                    height: 1),
              )),
          Positioned(
              top: 606,
              left: 30,
              child: Container(
                  width: 302,
                  height: 123,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    color: Color.fromRGBO(145, 56, 114, 1),
                  ))),
          const Positioned(
              top: 623,
              left: 65,
              child: Text(
                'Search By Mood',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Color.fromRGBO(255, 255, 255, 1),
                    fontFamily: 'Josefin Sans',
                    fontSize: 24,
                    letterSpacing:
                        0 /*percentages not used in flutter. defaulting to zero*/,
                    fontWeight: FontWeight.normal,
                    height: 1),
              )),
          Positioned(
              top: 220,
              left: 30,
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                  color: Color.fromRGBO(145, 56, 114, 1),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Text(
                      'Recently Viewed',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Color.fromRGBO(255, 255, 255, 1),
                          fontFamily: 'Josefin Sans',
                          fontSize: 24,
                          letterSpacing:
                              0 /*percentages not used in flutter. defaulting to zero*/,
                          fontWeight: FontWeight.normal,
                          height: 1),
                    ),
                  ],
                ),
              )),
          Positioned(
              top: 13.462890625,
              left: 13,
              child: Container(
                decoration: const BoxDecoration(),
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                        width: 47,
                        height: 47,
                        decoration: const BoxDecoration(),
                        child: Stack(children: <Widget>[
                          Positioned(
                              top: 21.54166603088379,
                              left: 21.54166603088379,
                              child: SvgPicture.asset(
                                  'assets/images/vector.svg',
                                  semanticsLabel: 'vector')),
                          Positioned(
                              top: 21.54166603088379,
                              left: 35.25,
                              child: SvgPicture.asset(
                                  'assets/images/vector.svg',
                                  semanticsLabel: 'vector')),
                          Positioned(
                              top: 21.54166603088379,
                              left: 7.833333492279053,
                              child: SvgPicture.asset(
                                  'assets/images/vector.svg',
                                  semanticsLabel: 'vector')),
                        ])),
                    const SizedBox(width: 244),
                    Container(
                        width: 37.96026611328125,
                        height: 37.96026611328125,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color.fromRGBO(240, 254, 244, 1),
                            width: 3,
                          ),
                          image: const DecorationImage(
                              image: AssetImage('assets/images/Ellipse1.png'),
                              fit: BoxFit.fitWidth),
                          borderRadius: const BorderRadius.all(
                              Radius.elliptical(
                                  37.96026611328125, 37.96026611328125)),
                        )),
                  ],
                ),
              )),
          const Positioned(
              top: 652,
              left: 439,
              child: Text(
                'Moodie',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Color.fromRGBO(207, 184, 66, 1),
                    fontFamily: 'Leckerli One',
                    fontSize: 40,
                    letterSpacing:
                        0 /*percentages not used in flutter. defaulting to zero*/,
                    fontWeight: FontWeight.normal,
                    height: 1),
              )
/*), Positioned(
                  top: 657,
                  left: 43,
                  child: null
              ), Positioned(
                  top: 657,
                  left: 149,
                  child: null
              ), Positioned(
                  top: 657,
                  left: 249,
                  child: null
              ), Positioned(
                  top: 688,
                  left: 42,
                  child: null
              ), Positioned(
                  top: 688,
                  left: 148,
                  child: null
              ), Positioned(
                  top: 688,
                  left: 248,
                  child: null*/
              ),
          const Positioned(
              top: 737,
              left: 43,
              child: Text(
                '©2LEIC13T2',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Color.fromRGBO(207, 185, 66, 1),
                    fontFamily: 'Josefin Sans',
                    fontSize: 12,
                    letterSpacing:
                        0 /*percentages not used in flutter. defaulting to zero*/,
                    fontWeight: FontWeight.normal,
                    height: 1),
              )),
          const Positioned(
              top: 737,
              left: 43,
              child: Text(
                '©2LEIC13T2',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Color.fromRGBO(207, 185, 66, 1),
                    fontFamily: 'Josefin Sans',
                    fontSize: 12,
                    letterSpacing:
                        0 /*percentages not used in flutter. defaulting to zero*/,
                    fontWeight: FontWeight.normal,
                    height: 1),
              )),
        ]));
  }
}
