import 'package:flutter/material.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/services/auth_service.dart';
import 'package:moodie/services/firestore_service.dart';

class WriteComment extends StatefulWidget {
  final FirestoreService ffs;
  final AuthService auth;
  final int movieId;
  final Function reloadComments;

  const WriteComment(
      {Key? key,
      required this.auth,
      required this.movieId,
      required this.ffs,
      required this.reloadComments})
      : super(key: key);

  @override
  State<WriteComment> createState() => _WriteCommentState();
}

class _WriteCommentState extends State<WriteComment> {
  late AuthService _auth;
  late int _movieId;
  late FirestoreService _ffs;
  String _comment = '';
  String _errorMessage = '';
  late Function _reloadComments;

  late List<Mood> _moods;
  late List<MoodRating> _moodRatings;

  void createMoods() {
    List<Mood> newMoods = [];
    List<MoodRating> newRatings = [];

    Mood currentMood = Mood("Funny", 0xffAF9300, 0xffCFB942, 0xffEFE614);
    MoodRating currentRating = MoodRating(currentMood, 0);
    newMoods.add(currentMood);
    newRatings.add(currentRating);

    currentMood = Mood("Gorey", 0xff8D2929, 0xffC34141, 0xffE51F1F);
    currentRating = MoodRating(currentMood, 0);
    newMoods.add(currentMood);
    newRatings.add(currentRating);

    currentMood = Mood("Sad", 0xff0D0B83, 0xff3578A8, 0xff1914E9);
    currentRating = MoodRating(currentMood, 0);
    newMoods.add(currentMood);
    newRatings.add(currentRating);

    currentMood = Mood("Steamy", 0xff96157A, 0xffB02091, 0xffEE13BE);
    currentRating = MoodRating(currentMood, 0);
    newMoods.add(currentMood);
    newRatings.add(currentRating);

    currentMood = Mood("Heartwarming", 0xff632C50, 0xff8A548D, 0xff946B97);
    currentRating = MoodRating(currentMood, 0);
    newMoods.add(currentMood);
    newRatings.add(currentRating);

    setState(() {
      _moods = newMoods;
      _moodRatings = newRatings;
    });
  }

  @override
  void initState() {
    _auth = widget.auth;
    _movieId = widget.movieId;
    _ffs = widget.ffs;
    _reloadComments = widget.reloadComments;
    createMoods();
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
                                  MediaQuery.of(context).size.width * 0.1,
                                  MediaQuery.of(context).size.width * 0.1),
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
                    SizedBox(width: MediaQuery.of(context).size.width * 0.05),
                    Expanded(
                      child: Column(
                        children: [
                          TextFormField(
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
                              counterStyle: const TextStyle(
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
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(
                              MediaQuery.of(context).size.width * 0.1,
                              MediaQuery.of(context).size.width * 0.1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          backgroundColor:
                              const Color.fromRGBO(146, 56, 114, 1),
                        ),
                        child: const Icon(Icons.check_rounded),
                        onPressed: () {
                          if (_comment.isEmpty) {
                            setState(() {
                              _errorMessage = 'Enter a valid comment';
                            });
                          } else {
                            _ffs.addComment(
                                _comment, _movieId, _auth.getCurrentUid()!, _moodRatings);
                            print(_ffs.getMovieComments(_movieId).toString());
                            _reloadComments();
                            Navigator.pop(context);
                          }
                        },
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8.0, 20, 8.0, 35),
                  child: Container(
                    color: const Color(0xff923872),
                    height: 3.5,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                      itemCount: 5,
                      itemBuilder: (BuildContext context, index) {
                        return SliderTheme(
                          data: SliderThemeData(
                            inactiveTrackColor:
                                Color(_moods[index].getDarkColor()),
                            thumbColor: Color(_moods[index].getMediumColor()),
                            activeTrackColor:
                                Color(_moods[index].getLightColor()),
                            thumbShape:
                                const RoundSliderThumbShape(enabledThumbRadius: 21),
                            trackHeight: 40,
                            trackShape: const RoundedRectSliderTrackShape(),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Slider(
                                  value: _moodRatings[index].getRating(),
                                  min: 0,
                                  max: 100,
                                  onChanged: (newRating) => setState(() =>
                                      _moodRatings[index]
                                          .setRating(newRating))),
                              Text(
                                _moods[index].getMoodName(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Josefin Sans',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
