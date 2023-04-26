import 'package:flutter/material.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/screens/authentication/wrapper.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/screens/view_comment.dart';
import 'package:moodie/screens/write_comment.dart';
import 'package:moodie/services/auth_service.dart';
import 'package:moodie/services/tmdb_service.dart';
import 'package:moodie/services/firestore_service.dart';

class Movie extends StatefulWidget {
  final int id;
  final AuthService auth;
  final TmdbService tmdb;
  final FirestoreService fss;

  const Movie({
    super.key,
    required this.id,
    required this.tmdb,
    required this.auth,
    required this.fss,
  });

  @override
  State<Movie> createState() => _MovieState();
}

class _MovieState extends State<Movie> {
  List<Comment> _listComments = [];
  int _numComments = 5;
  Map _info = {};
  bool _loading = true;
  late int _id;
  late TmdbService _tmdb;
  late AuthService _auth;
  late FirestoreService _fss;

  void loadComments() async {
    Map result = (await _tmdb.getMovieDetails(_id));
    List<Comment> result2 = (await _fss.getMovieComments(_id));
    /*
    print("Id do filme:");
    print(_id);
    print("Número de comentários:");
    print (_fss.getMovieComments(_id).length);
    */

    setState(() {
      _info = result;
      _listComments = result2;
      _loading = false;
      _numComments = 5 < _listComments.length ? 5 : _listComments.length;
    });
    //_fss.getAllComments();
    for (Comment c in _listComments) {
      c.printCommentInfo();
      for (MoodRating m in c.getMoods()) {
        print(m.getMood().getMoodName() + ' ');
        print(m.getRating());
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _auth = widget.auth;
    _tmdb = widget.tmdb;
    _fss = widget.fss;
    _id = widget.id;
    loadComments();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const CircularProgressIndicator();
    } else {
      return Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [
            Color(0xff6F1C54),
            Color(0xff6F1C54),
            Color(0xff4A1D3A),
            Color(0xff281E26),
          ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
          child: Scaffold(
            extendBodyBehindAppBar: true,
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              toolbarHeight: 70,
              leading: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: CircleAvatar(
                  backgroundColor: const Color(0xff6F1C54),
                  child: IconButton(
                    color: const Color(0xffCEB846),
                    icon: const Icon(Icons.arrow_back_ios_new),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Builder(
                    builder: (context) => Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 3.0),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        iconSize: 30,
                        padding: EdgeInsets.zero,
                        icon: Image.asset('./assets/images/avatar.png'),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => _auth.isLoggedIn()
                                  ? const Profile()
                                  : const AuthWrapper(),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            body: Stack(alignment: AlignmentDirectional.topCenter, children: [
              SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 230,
                  child: _info['backdrop_path'] == null
                      ? Image.asset('assets/images/noPreview.jpg',
                          fit: BoxFit.cover)
                      : Image.network(
                          'https://image.tmdb.org/t/p/w500${_info['backdrop_path']}',
                          fit: BoxFit.cover)),
              Padding(
                  padding: const EdgeInsets.only(top: 210),
                  child: Container(
                      padding: const EdgeInsets.all(20.0),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              Color(0xff6F1C54),
                              Color(0xff6F1C54),
                              Color(0xff4A1D3A),
                              Color(0xff281E26),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20.0),
                          topRight: Radius.circular(20.0),
                        ),
                      ),
                      child: Column(children: [
                        Padding(
                          padding:
                              const EdgeInsets.fromLTRB(10.0, 5.0, 10.0, 10.0),
                          child: Text(
                            '${_info['title']}',
                            softWrap: true,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Josefin Sans',
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 40,
                            ),
                          ),
                        ),
                        Container(
                          padding:
                              const EdgeInsets.fromLTRB(10.0, 5.0, 10.0, 5.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.0),
                            color: const Color(0xff923872),
                          ),
                          child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.15,
                                child: Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: Text(
                                      '${_info['overview']}',
                                      softWrap: true,
                                      style: const TextStyle(
                                        fontFamily: 'Josefin Sans',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              )),
                        ),
                        /*
                          Padding(
                            padding: const EdgeInsets.only(top: 25),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  width: 110,
                                  padding: const EdgeInsets.only(
                                      left: 15.0, right: 15.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15.0),
                                    color: const Color(0xff923872),
                                  ),
                                  child: const Padding(
                                    padding: EdgeInsets.fromLTRB(0, 15, 0, 15),
                                    child: Text(
                                      'Poggers',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Josefin Sans',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 110,
                                  padding: const EdgeInsets.only(
                                      left: 15.0, right: 15.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15.0),
                                    color: const Color(0xff923872),
                                  ),
                                  child: const Padding(
                                    padding: EdgeInsets.fromLTRB(0, 15, 0, 15),
                                    child: Text(
                                      'Gorey',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Josefin Sans',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 110,
                                  padding: const EdgeInsets.only(
                                      left: 15.0, right: 15.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15.0),
                                    color: const Color(0xff923872),
                                  ),
                                  child: const Padding(
                                    padding: EdgeInsets.fromLTRB(0, 15, 0, 15),
                                    child: Text(
                                      'Sad',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Josefin Sans',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),*/
                        Container(
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: Color(0xff923872),
                                width: 2.5,
                              ),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 20, bottom: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Builder(
                                  builder: (context) => SizedBox(
                                    height: 50,
                                    width: 50,
                                    child: IconButton(
                                      iconSize: 30,
                                      padding: EdgeInsets.zero,
                                      icon: Image.asset(
                                          './assets/images/avatar.png'),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                _auth.isLoggedIn()
                                                    ? const Profile()
                                                    : const AuthWrapper(),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 40,
                                  width: 230,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      contentPadding:
                                          const EdgeInsets.only(left: 10.0),
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                        borderSide: const BorderSide(
                                          width: 0,
                                          style: BorderStyle.none,
                                        ),
                                      ),
                                      filled: true,
                                      fillColor: const Color(0xff923872),
                                      hintText: 'Write a comment',
                                      hintStyle: const TextStyle(
                                        fontFamily: 'Josefin Sans',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: const Color(0xff923872),
                                  ),
                                  child: IconButton(
                                    color: Colors.white,
                                    icon: const Icon(Icons.shortcut),
                                    onPressed: () {
                                      if (_auth.isLoggedIn()) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  WriteComment(
                                                    ffs: _fss,
                                                    auth: _auth,
                                                    movieId: _id,
                                                    reloadComments:
                                                        loadComments,
                                                  )),
                                        );
                                      } else {
                                        showDialog<String>(
                                          context: context,
                                          builder: (BuildContext context) =>
                                              AlertDialog(
                                            title: const Text('Log In'),
                                            content: const Text(
                                                'Only logged in users can leave a comment!'),
                                            actions: <Widget>[
                                              TextButton(
                                                onPressed: () => Navigator.pop(
                                                    context, 'OK'),
                                                child: const Text('OK'),
                                              ),
                                            ],
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                            child: ListView.builder(
                                padding: const EdgeInsets.only(top: 15),
                                itemCount: _numComments,
                                itemBuilder: (BuildContext context, index) {
                                  return Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 15),
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(50.0),
                                            topRight: Radius.circular(20.0),
                                            bottomLeft: Radius.circular(50.0),
                                            bottomRight: Radius.circular(20.0),
                                          ),
                                          color: Color(0xff923872),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              top: 5, bottom: 5),
                                          child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Builder(
                                                  builder: (context) =>
                                                      SizedBox(
                                                    height: 50,
                                                    width: 50,
                                                    child: IconButton(
                                                      iconSize: 30,
                                                      padding: EdgeInsets.zero,
                                                      icon: Image.asset(
                                                          './assets/images/avatar.png'),
                                                      onPressed: () {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (context) => _auth
                                                                    .isLoggedIn()
                                                                ? const Profile()
                                                                : const AuthWrapper(),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              ViewComment(
                                                                  comment:
                                                                      _listComments[
                                                                          index],
                                                                  ffs: _fss,
                                                                  movieId:
                                                                      widget.id,
                                                                  reloadComments:
                                                                      loadComments)),
                                                    );
                                                  },
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                            .fromLTRB(
                                                        10.0, 5.0, 10.0, 5.0),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20.0),
                                                      color: const Color(
                                                          0xff6F1C54),
                                                    ),
                                                    child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(15),
                                                        child: Container(
                                                          width: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .width *
                                                              0.6,
                                                          constraints:
                                                              BoxConstraints(
                                                            maxHeight: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.1,
                                                          ),
                                                          child: Expanded(
                                                            child:
                                                                SingleChildScrollView(
                                                              scrollDirection:
                                                                  Axis.vertical,
                                                              child: Text(
                                                                '${_listComments[index].getComment()}',
                                                                softWrap: true,
                                                                style:
                                                                    const TextStyle(
                                                                  fontFamily:
                                                                      'Josefin Sans',
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: 20,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        )),
                                                  ),
                                                ),
                                              ]),
                                        ),
                                      ));
                                }))
                      ]))),
            ]),
          ));
    }
  }
}
