import 'package:flutter/material.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/services/auth_service.dart';
import 'package:moodie/services/firestore_service.dart';

class Comment extends StatefulWidget {
  final FirestoreService ffs;
  final AuthService auth;
  final int movieId;
  final Function reloadComments;

  const Comment(
      {Key? key, required this.auth, required this.movieId, required this.ffs, required this.reloadComments})
      : super(key: key);

  @override
  State<Comment> createState() => _CommentState();
}

class _CommentState extends State<Comment> {
  late AuthService _auth;
  late int _movieId;
  late FirestoreService _ffs;
  String _comment = '';
  String _errorMessage = '';
  late Function _reloadComments;
  double rating1=0;
  double rating2=0;
  double rating3=0;
  double rating4=0;
  double rating5=0;


  @override
  void initState() {
    _auth = widget.auth;
    _movieId = widget.movieId;
    _ffs = widget.ffs;
    _reloadComments = widget.reloadComments;
    super.initState();
  }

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
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SafeArea(
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(
                            iconSize: 15,
                            padding: EdgeInsets.zero,
                            icon: Image.asset('./assets/images/avatar.png'),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Profile(),
                                ),
                              );
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(
                                    MediaQuery
                                        .of(context)
                                        .size
                                        .width * 0.1,
                                    MediaQuery
                                        .of(context)
                                        .size
                                        .width * 0.1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                backgroundColor:
                                const Color.fromRGBO(146, 56, 114, 1),
                              ),
                              child: const Icon(Icons.arrow_back_ios_new),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: MediaQuery
                          .of(context)
                          .size
                          .width * 0.05),
                      Expanded(
                        child: Column(
                          children: [
                            TextFormField(
                              enabled: false,
                              minLines: 20,
                              maxLines: 30,
                              maxLength: 1000,
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                              ),
                              onChanged: (val) {
                                setState(() => _comment = val);
                                setState(() {
                                  _errorMessage = '';
                                });
                              },
                              decoration: InputDecoration(
                                counterText: "",
                                errorStyle: const TextStyle(height: 0),
                                contentPadding: const EdgeInsets.all(10.0),
                                fillColor: const Color.fromRGBO(146, 56, 114, 1),
                                filled: true,
                                hintText: 'Write a comment',
                                hintStyle: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                                border: InputBorder.none,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide:
                                  const BorderSide(color: Colors.transparent),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide:
                                  const BorderSide(color: Colors.transparent),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                _errorMessage,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Color(0xffCEB846),
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton.icon(
                                  style: TextButton.styleFrom(foregroundColor: const Color(0xffCFB942), textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Inter')),
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.create_outlined,
                                  ),
                                  label: const Text("Edit"),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                TextButton.icon(
                                  style: TextButton.styleFrom(foregroundColor: const Color(0xffCFB942), textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Inter')),
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
                                  ),
                                  label: const Text("Delete"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(
                                MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.1,
                                MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            backgroundColor: const Color.fromRGBO(146, 56, 114, 1),
                          ),
                          child: const Icon(Icons.check_rounded),
                          onPressed: () {
                            if (_comment.isEmpty) {
                              setState(() {
                                _errorMessage = 'Enter a valid comment';
                              });
                            } else {
                              _ffs.addComment(_comment, _movieId, _auth.getCurrentUid()!);
                              print(_ffs.getMovieComments(_movieId).toString());
                              _reloadComments();
                              Navigator.pop(context);
                            }
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Container(color: const Color(0xff923872),
                      height: 3.5,
                    ),
                  ),
                  const SizedBox(height: 35,),
                  Row(
                    children: [
                      const SizedBox(width: 10),
                      Expanded(
                        child: SliderTheme(
                          data: const SliderThemeData(
                            disabledInactiveTrackColor: Color(0xff8D2929),
                            disabledThumbColor: Color(0xffC34141),
                            disabledActiveTrackColor: Color(0xffE51F1F),
                            thumbShape:
                            RoundSliderThumbShape(enabledThumbRadius: 21),
                            trackHeight: 40,
                            trackShape: RoundedRectSliderTrackShape(),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Slider(
                                  value: rating1,
                                  min: 0,
                                  max: 100,
                                  onChanged: null),
                              const Text("Gorey", style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Josefin Sans',
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                  const SizedBox(height: 15,),
                  Row(
                    children: [
                      const SizedBox(width: 10),
                      Expanded(
                        child: SliderTheme(
                          data: const SliderThemeData(
                            disabledInactiveTrackColor: Color(0xffAF9300),
                            disabledThumbColor: Color(0xffCFB942),
                            disabledActiveTrackColor: Color(0xffEFE614),
                            thumbShape:
                            RoundSliderThumbShape(enabledThumbRadius: 21),
                            trackHeight: 40,
                            trackShape: RoundedRectSliderTrackShape(),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Slider(
                                  value: rating2,
                                  min: 0,
                                  max: 100,
                                  onChanged: null),
                              const Text("Funny", style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Josefin Sans',
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                  const SizedBox(height: 15,),
                  Row(
                    children: [
                      const SizedBox(width: 10),
                      Expanded(
                        child: SliderTheme(
                          data: const SliderThemeData(
                            disabledInactiveTrackColor: Color(0xff0D0B83),
                            disabledThumbColor: Color(0xff3578A8),
                            disabledActiveTrackColor: Color(0xff1914E9),
                            thumbShape:
                            RoundSliderThumbShape(enabledThumbRadius: 21),
                            trackHeight: 40,
                            trackShape: RoundedRectSliderTrackShape(),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Slider(
                                  value: rating3,
                                  min: 0,
                                  max: 100,
                                  onChanged: null),
                              const Text("Sad", style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Josefin Sans',
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                  const SizedBox(height: 15,),
                  Row(
                    children: [
                      const SizedBox(width: 10),
                      Expanded(
                        child: SliderTheme(
                          data: const SliderThemeData(
                            disabledInactiveTrackColor: Color(0xff96157A),
                            disabledThumbColor: Color(0xffB02091),
                            disabledActiveTrackColor: Color(0xffEE13BE),
                            thumbShape:
                            RoundSliderThumbShape(enabledThumbRadius: 21),
                            trackHeight: 40,
                            trackShape: RoundedRectSliderTrackShape(),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Slider(
                                  value: rating4,
                                  min: 0,
                                  max: 100,
                                  onChanged: null),
                              const Text("Steamy", style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Josefin Sans',
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                  const SizedBox(height: 15,),
                  Row(
                    children: [
                      const SizedBox(width: 10),
                      Expanded(
                        child: SliderTheme(
                          data: const SliderThemeData(
                            disabledInactiveTrackColor: Color(0xff632C50),
                            disabledThumbColor: Color(0xff8A548D),
                            disabledActiveTrackColor: Color(0xff946B97),
                            thumbShape:
                            RoundSliderThumbShape(enabledThumbRadius: 21),
                            trackHeight: 40,
                            trackShape: RoundedRectSliderTrackShape(),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Slider(
                                  value: rating5,
                                  min: 0,
                                  max: 100,
                                  onChanged: null),
                              const Text("Heartwarming", style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Josefin Sans',
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                ],
              ),
            ),
          )),
    );
  }
}