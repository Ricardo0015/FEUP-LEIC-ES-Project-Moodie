import 'package:flutter/material.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/screens/movie.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/services/tmdb_service.dart';
import 'package:moodie/common/loadingpage.dart';
import '../services/authentication/auth_service.dart';

class Profile extends StatefulWidget {
  String userId;

  Profile({Key? key, required this.userId}) : super(key: key);

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final AuthService _auth = AuthService();
  final FirestoreService _fss = FirestoreService();
  final TmdbService _tmdb = TmdbService();

  List _listMovieComments = [];
  bool _loading = true;
  late String _uid;
  late String _displayName;
  late String _profilePic;

  profilePicturePopup(BuildContext context, {VoidCallback? okClick}) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color.fromRGBO(112, 29, 83, 1),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          surfaceTintColor: const Color.fromRGBO(146, 56, 114, 1),
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          content: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 15),
                const Text(
                  "To update your profile picture, visit the Gravatar Profile associated with this email address",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Color(0xffffffff),
                    letterSpacing: 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: okClick,
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromRGBO(146, 56, 114, 1)),
                    child: const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 35),
                      child: Text(
                        "Ok",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void loadUserInfo() async {
    await Future.delayed(Duration(seconds: 1));

    List<Comment> comments = (await _fss.getUserComments(_uid));
    List movies = [];

    //Remove duplicate movies
    final ids = <dynamic>{};
    comments.retainWhere((c) => ids.add(c.getMovieId()));

    for (var c in comments) {
      Map movie = await _tmdb.getMovieDetails(c.getMovieId());
      movies.add(movie);
    }
    String displayName;
    String profilePic;

    displayName = await _fss.getDisplayNameById(_uid);
    profilePic = await _auth.getProfileImageWithUID(160, _uid);

    setState(() {
      _profilePic = profilePic;
      _displayName = displayName;
      _listMovieComments = movies;
      _loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _uid = widget.userId;
    loadUserInfo();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const LoadingPage();
    } else {
      return Container(
          key: const Key("profileScreen"),
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [
            Color(0xff6F1C54),
            Color(0xff6F1C54),
            Color(0xff4A1D3A),
            Color(0xff281E26),
          ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              toolbarHeight: 70,
              leading: IconButton(
                color: const Color(0xffCEB846),
                icon: const Icon(Icons.arrow_back_ios_new),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              title: Text(
                _displayName,
                style: const TextStyle(
                  fontFamily: 'Josefin Sans',
                  fontSize: 40.0,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
                softWrap: true,
              ),
              actions: [
                _auth.getCurrentUid() == _uid
                    ? Builder(
                        builder: (context) => IconButton(
                          key: const Key("settingsButton"),
                          icon: const Icon(Icons.settings),
                          iconSize: 40.0,
                          color: Colors.white,
                          onPressed: () => Scaffold.of(context).openEndDrawer(),
                          tooltip: MaterialLocalizations.of(context)
                              .openAppDrawerTooltip,
                        ),
                      )
                    : const SizedBox(),
              ],
            ),
            endDrawer: _auth.getCurrentUid() == _uid
                ? Drawer(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        const SizedBox(
                          height: 115.0,
                          child: DrawerHeader(
                            decoration: BoxDecoration(
                              color: Color(0xff6F1C54),
                              borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(10.0),
                                  bottomLeft: Radius.circular(10.0)),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Text(
                                'Settings',
                                style: TextStyle(
                                  fontFamily: 'Josefin Sans',
                                  fontSize: 30.0,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                        ListTile(
                          key: const Key("logoutButton"),
                          leading: const Icon(
                            Icons.logout,
                            color: Color.fromRGBO(112, 29, 83, 1),
                          ),
                          title: const Text(
                            'Log out',
                            style: TextStyle(
                              fontFamily: 'Josefin Sans',
                              fontSize: 18.0,
                            ),
                          ),
                          onTap: () async {
                            await _auth.logOut();
                            if (context.mounted) {
                              int count = 0;
                              Navigator.of(context)
                                  .popUntil((_) => count++ >= 2);
                            }
                          },
                        ),
                      ],
                    ),
                  )
                : null,
            body: Stack(alignment: AlignmentDirectional.topCenter, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(30.0, 130.0, 30.0, 0.0),
                child: Container(
                    height: MediaQuery.of(context).size.height * 0.9,
                    padding: const EdgeInsets.all(20.0),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20.0),
                        topRight: Radius.circular(20.0),
                      ),
                      color: Colors.white,
                    ),
                    child: CustomScrollView(slivers: [
                      SliverFillRemaining(
                        child: Column(
                          children: [
                            Container(
                                decoration: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Color(0xff6F1C54),
                                      width: 2.5,
                                    ),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                      40.0, 20.0, 40.0, 10.0),
                                  child: Text(
                                    _uid == _auth.getCurrentUid()
                                        ? 'Your comments'
                                        : 'Comments',
                                    style: const TextStyle(
                                      fontFamily: 'Josefin Sans',
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontSize: 30,
                                    ),
                                  ),
                                )),
                            Expanded(
                              child: ListView.builder(
                                itemCount: _listMovieComments.length,
                                itemBuilder: (BuildContext context, index) {
                                  return InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => Movie(
                                                id: _listMovieComments[index]
                                                    ['id'],
                                                tmdb: _tmdb,
                                                fss: _fss)),
                                      );
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          top: 15.0, bottom: 15.0),
                                      child: Container(
                                        clipBehavior: Clip.hardEdge,
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.2,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                          image: DecorationImage(
                                            image: _listMovieComments[index]
                                                        ['backdrop_path'] ==
                                                    null
                                                ? const AssetImage(
                                                        'assets/images/noPreview.jpg')
                                                    as ImageProvider<Object>
                                                : NetworkImage(
                                                    _tmdb.buildBackdropUrl(
                                                        _listMovieComments[
                                                                index]
                                                            ['backdrop_path'])),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        child: Align(
                                          alignment: Alignment.bottomCenter,
                                          child: Container(
                                            padding: const EdgeInsets.fromLTRB(
                                                10.0, 5.0, 10.0, 5.0),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              color: const Color.fromRGBO(
                                                  207, 185, 66, 1),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 15.0, right: 15.0),
                                              child: Text(
                                                _listMovieComments[index]
                                                    ['title'],
                                                style: const TextStyle(
                                                  fontFamily: 'Josefin Sans',
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 24,
                                                  color: Colors.white,
                                                ),
                                              ),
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
                      )
                    ])),
              ),
              InkWell(
                onTap: () {
                  profilePicturePopup(context, okClick: () {
                    Navigator.pop(context);
                  });
                },
                child: Container(
                  height: 160,
                  width: 160,
                  decoration: BoxDecoration(
                    border:
                        Border.all(color: const Color(0xff6F1C54), width: 15.0),
                    shape: BoxShape.circle,
                  ),
                  child: Container(
                    height: 160,
                    width: 160,
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 5.0),
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          fit: BoxFit.fill,
                          image: NetworkImage(_profilePic),
                        )),
                  ),
                ),
              )
            ]),
          ));
    }
  }
}
