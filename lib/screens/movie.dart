import 'package:flutter/material.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/services/authentication/profile_login_wrapper.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/screens/view_comment.dart';
import 'package:moodie/screens/write_comment.dart';
import 'package:moodie/services/authentication/auth_service.dart';
import 'package:moodie/services/tmdb_service.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/common/loadingpage.dart';
import 'package:moodie/globals.dart' as globals;

class Movie extends StatefulWidget {
  final int id;
  final TmdbService tmdb;
  final FirestoreService fss;

  const Movie({
    super.key,
    required this.id,
    required this.tmdb,
    required this.fss,
  });

  @override
  State<Movie> createState() => _MovieState();
}

class _MovieState extends State<Movie> {
  List<Comment> _listComments = [];
  List<String> _listProfilePics = [];
  List<String> _listDisplayNames = [];
  int _numComments = 20;
  Map _info = {};
  List<MoodRating> _moodRatings = [];
  bool _loading = true;
  bool _rated = false;
  late int _id;
  late TmdbService _tmdb;
  final AuthService _auth = AuthService();
  late FirestoreService _fss;
  late String _currentDisplayName;

  void loadComments() async {
    Map result = (await _tmdb.getMovieDetails(_id));
    List<Comment> result2 = (await _fss.getMovieComments(_id));
    List<MoodRating> result3 = (await _fss.getMovieRatings(_id))
      ..sort((a, b) =>
          a.getMood().getMoodName().compareTo(b.getMood().getMoodName()));

    List<String> profileResults = [];

    for (Comment comment in result2) {
      String profileImage =
          (await _auth.getProfileImageWithUID(50, comment.getUserId()));
      print(profileImage);
      profileResults.add(profileImage);
    }
    setState(() {
      _listProfilePics = profileResults;
    });

    List<String> usernamesResults = [];

    for (Comment comment in result2) {
      String displayName = (await _fss.getDisplayNameById(comment.getUserId()));
      usernamesResults.add(displayName);
    }

    setState(() {
      _listDisplayNames = usernamesResults;
      _info = result;
      _listComments = result2;
      _moodRatings = result3;
      _loading = false;
      _numComments = 20 < _listComments.length ? 20 : _listComments.length;
      double sum = 0;
      if (_listComments.isEmpty) {
        _rated = false;
      } else {
        for (MoodRating m in _moodRatings) {
          sum += m.getRating();
        }
        sum == 0 ? _rated = false : _rated = true;
      }
    });
  }

  void addMovie() async {
    if (!(await _fss.isMovieInDatabase(_id))) {
      _fss.addMovie(_id, globals.moods);
    }
  }

  @override
  void initState() {
    super.initState();
    _tmdb = widget.tmdb;
    _fss = widget.fss;
    _id = widget.id;
    addMovie();
    loadComments();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const LoadingPage();
    } else {
      return Container(
          key: const Key("movieScreen"),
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
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 3.0),
                      shape: BoxShape.circle,
                    ),
                    child: FloatingActionButton(
                      key: const Key("loginButton"),
                      shape: const CircleBorder(),
                      child: ClipOval(
                          child: Image.network(
                        _auth.getProfileImage(50),
                        fit: BoxFit.cover,
                      )),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileLoginWrapper(),
                          ),
                        );
                      },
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
              Flex(direction: Axis.vertical, children: [
                Expanded(
                    child: Padding(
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
                                padding: const EdgeInsets.fromLTRB(
                                    10.0, 5.0, 10.0, 10.0),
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
                              Expanded(
                                  child: SingleChildScrollView(
                                      child: Column(children: [
                                Container(
                                  padding: const EdgeInsets.fromLTRB(
                                      10.0, 5.0, 10.0, 5.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
                                    color: const Color(0xff923872),
                                  ),
                                  child: Padding(
                                      padding: const EdgeInsets.all(15),
                                      child: Container(
                                        constraints: BoxConstraints(
                                          maxHeight: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.15,
                                        ),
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
                                      )),
                                ),
                                SizedBox(
                                    height: _rated ? 60 : 0,
                                    child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        padding: EdgeInsets.zero,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemCount: 3,
                                        itemBuilder:
                                            (BuildContext context, index) {
                                          return Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 5, right: 5),
                                              child: Stack(
                                                  alignment:
                                                      AlignmentDirectional
                                                          .center,
                                                  children: [
                                                    SizedBox(
                                                      width: 110.0,
                                                      height: 30.0,
                                                      child: DecoratedBox(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      15.0),
                                                          color: const Color(
                                                              0xff923872),
                                                        ),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      left: 0,
                                                      child: SizedBox(
                                                        width: _listComments
                                                                .isEmpty
                                                            ? 0
                                                            : (_moodRatings[index].getRating() /
                                                                            _listComments
                                                                                .length <
                                                                        20 &&
                                                                    _moodRatings[index].getRating() /
                                                                            _listComments
                                                                                .length >
                                                                        0)
                                                                ? 20
                                                                : (_moodRatings[index]
                                                                            .getRating() /
                                                                        _listComments
                                                                            .length) *
                                                                    110 /
                                                                    100,
                                                        height: 30.0,
                                                        child: DecoratedBox(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        15.0),
                                                            color: Color(
                                                                _moodRatings[
                                                                        index]
                                                                    .getMood()
                                                                    .getMediumColor()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Text(
                                                      _moodRatings[index]
                                                          .getMood()
                                                          .getMoodName(),
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: const TextStyle(
                                                        fontFamily:
                                                            'Josefin Sans',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 15,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ]));
                                        })),
                                SizedBox(
                                    height: _rated ? 30 : 0,
                                    child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        padding: EdgeInsets.zero,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemCount: 2,
                                        itemBuilder:
                                            (BuildContext context, index) {
                                          return Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 5, right: 5),
                                              child: Stack(
                                                  alignment:
                                                      AlignmentDirectional
                                                          .center,
                                                  children: [
                                                    SizedBox(
                                                      width: 110.0,
                                                      height: 30.0,
                                                      child: DecoratedBox(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      15.0),
                                                          color: const Color(
                                                              0xff923872),
                                                        ),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      left: 0,
                                                      child: SizedBox(
                                                        width: _listComments
                                                                .isEmpty
                                                            ? 0
                                                            : (_moodRatings[index + 3].getRating() /
                                                                            _listComments
                                                                                .length <
                                                                        20 &&
                                                                    _moodRatings[index + 3].getRating() /
                                                                            _listComments
                                                                                .length >
                                                                        0)
                                                                ? 20
                                                                : (_moodRatings[index +
                                                                                3]
                                                                            .getRating() /
                                                                        _listComments
                                                                            .length) *
                                                                    110 /
                                                                    100,
                                                        height: 30.0,
                                                        child: DecoratedBox(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        15.0),
                                                            color: Color(
                                                                _moodRatings[
                                                                        index +
                                                                            3]
                                                                    .getMood()
                                                                    .getMediumColor()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Text(
                                                      _moodRatings[index + 3]
                                                          .getMood()
                                                          .getMoodName(),
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: const TextStyle(
                                                        fontFamily:
                                                            'Josefin Sans',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 15,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ]));
                                        })),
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
                                      padding: const EdgeInsets.only(
                                          top: 10, bottom: 10),
                                      child: (() {
                                        if (_auth.isLoggedIn()) {
                                          return Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Builder(
                                                builder: (context) => SizedBox(
                                                  height: 40,
                                                  width: 40,
                                                  child: FloatingActionButton(
                                                    shape: const CircleBorder(),
                                                    child: ClipOval(
                                                        child: Image.network(
                                                      _auth.getProfileImage(50),
                                                      fit: BoxFit.cover,
                                                    )),
                                                    onPressed: () {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              const ProfileLoginWrapper(),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                              const Text(
                                                'Write a review',
                                                softWrap: true,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontFamily: 'Josefin Sans',
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                  fontSize: 22,
                                                ),
                                              ),
                                              Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  color:
                                                      const Color(0xff923872),
                                                ),
                                                child: IconButton(
                                                  key: const Key(
                                                      "addCommentButton"),
                                                  color: Colors.white,
                                                  icon: const Icon(Icons.add),
                                                  onPressed: () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              WriteComment(
                                                                ffs: _fss,
                                                                movieId: _id,
                                                                reloadComments:
                                                                    loadComments,
                                                              )),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          );
                                        }
                                        return Padding(
                                          padding: const EdgeInsets.all(5.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: Colors.white,
                                                      width: 3.0),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: FloatingActionButton(
                                                  key: const Key("loginButton"),
                                                  shape: const CircleBorder(),
                                                  child: ClipOval(
                                                      child: Image.network(
                                                    _auth.getProfileImage(50),
                                                    fit: BoxFit.cover,
                                                  )),
                                                  onPressed: () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            const ProfileLoginWrapper(),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                              const Text(
                                                'Log in to write a comment',
                                                softWrap: true,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontFamily: 'Josefin Sans',
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                  fontSize: 22,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      })()),
                                ),
                                ListView.builder(
                                    padding: const EdgeInsets.only(top: 15),
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: _numComments,
                                    itemBuilder: (BuildContext context, index) {
                                      return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Builder(
                                              builder: (context) => SizedBox(
                                                height: 40,
                                                width: 40,
                                                child: FloatingActionButton(
                                                  shape: const CircleBorder(),
                                                  child: ClipOval(
                                                      child: Image.network(
                                                    _listProfilePics[index],
                                                    fit: BoxFit.cover,
                                                  )),
                                                  onPressed: () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) => _auth
                                                                .isLoggedIn()
                                                            ? Profile(
                                                                userId: _listComments[
                                                                        index]
                                                                    .getUserId())
                                                            : const ProfileLoginWrapper(),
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
                                                              reloadComments:
                                                                  loadComments)),
                                                );
                                              },
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 15),
                                                  child: Container(
                                                      decoration:
                                                          const BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.all(
                                                          Radius.circular(20.0),
                                                        ),
                                                        color:
                                                            Color(0xff923872),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(5.0),
                                                        child: Column(
                                                            children: [
                                                              SizedBox(
                                                                  width: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .width *
                                                                      0.6,
                                                                  child: Padding(
                                                                      padding: const EdgeInsets.all(5.0),
                                                                      child: Text(
                                                                        _listDisplayNames[
                                                                            index],
                                                                        softWrap:
                                                                            false,
                                                                        overflow:
                                                                            TextOverflow.ellipsis,
                                                                        style:
                                                                            const TextStyle(
                                                                          fontFamily:
                                                                              'Josefin Sans',
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          fontSize:
                                                                              20,
                                                                          color:
                                                                              Colors.white,
                                                                        ),
                                                                      ))),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                            .only(
                                                                        bottom:
                                                                            5.0),
                                                                child:
                                                                    Container(
                                                                  padding:
                                                                      const EdgeInsets
                                                                              .fromLTRB(
                                                                          10.0,
                                                                          5.0,
                                                                          10.0,
                                                                          5.0),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            20.0),
                                                                    color: const Color(
                                                                        0xff6F1C54),
                                                                  ),
                                                                  child: Padding(
                                                                      padding: const EdgeInsets.all(15),
                                                                      child: Container(
                                                                        width: MediaQuery.of(context).size.width *
                                                                            0.6,
                                                                        constraints:
                                                                            BoxConstraints(
                                                                          maxHeight:
                                                                              MediaQuery.of(context).size.height * 0.1,
                                                                        ),
                                                                        child:
                                                                            SingleChildScrollView(
                                                                          scrollDirection:
                                                                              Axis.vertical,
                                                                          child:
                                                                              Text(
                                                                            _listComments[index].getComment(),
                                                                            softWrap:
                                                                                true,
                                                                            style:
                                                                                const TextStyle(
                                                                              fontFamily: 'Josefin Sans',
                                                                              fontWeight: FontWeight.bold,
                                                                              fontSize: 20,
                                                                              color: Colors.white,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      )),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                  height: 30,
                                                                  child: ListView
                                                                      .builder(
                                                                          scrollDirection: Axis
                                                                              .horizontal,
                                                                          padding: EdgeInsets
                                                                              .zero,
                                                                          physics:
                                                                              const NeverScrollableScrollPhysics(),
                                                                          shrinkWrap:
                                                                              true,
                                                                          itemCount:
                                                                              3,
                                                                          itemBuilder:
                                                                              (BuildContext ctx, idx) {
                                                                            return Padding(
                                                                                padding: const EdgeInsets.only(left: 5, right: 5),
                                                                                child: Stack(alignment: AlignmentDirectional.center, children: [
                                                                                  SizedBox(
                                                                                    width: 80.0,
                                                                                    height: 28.0,
                                                                                    child: DecoratedBox(
                                                                                      decoration: BoxDecoration(
                                                                                        borderRadius: BorderRadius.circular(15.0),
                                                                                        color: const Color(0xff6F1C54),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                  Positioned(
                                                                                    left: 0,
                                                                                    child: SizedBox(
                                                                                      width: (_listComments[index].getMoods()[idx].getRating() < 20 && _listComments[index].getMoods()[idx].getRating() > 0) ? 20 : _listComments[index].getMoods()[idx].getRating() * 80 / 100,
                                                                                      height: 28.0,
                                                                                      child: DecoratedBox(
                                                                                        decoration: BoxDecoration(
                                                                                          borderRadius: BorderRadius.circular(15.0),
                                                                                          color: Color(_listComments[index].getMoods()[idx].getMood().getMediumColor()),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                  Text(
                                                                                    _listComments[index].getMoods()[idx].getMood().getMoodName(),
                                                                                    textAlign: TextAlign.center,
                                                                                    style: const TextStyle(
                                                                                      fontFamily: 'Josefin Sans',
                                                                                      fontWeight: FontWeight.bold,
                                                                                      fontSize: 15,
                                                                                      color: Colors.white,
                                                                                    ),
                                                                                  ),
                                                                                ]));
                                                                          })),
                                                            ]),
                                                      ))),
                                            )
                                          ]);
                                    })
                              ]))),
                            ]))))
              ])
            ]),
          ));
    }
  }
}
