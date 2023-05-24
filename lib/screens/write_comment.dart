import 'package:flutter/material.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/services/authentication/auth_service.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/globals.dart' as globals;

class WriteComment extends StatefulWidget {
  final FirestoreService ffs;
  final int movieId;
  final Function reloadComments;

  const WriteComment(
      {super.key,
      required this.movieId,
      required this.ffs,
      required this.reloadComments});

  @override
  State<WriteComment> createState() => _WriteCommentState();
}

class _WriteCommentState extends State<WriteComment> {
  final AuthService _auth = AuthService();
  late int _movieId;
  late FirestoreService _ffs;
  String _comment = '';
  String _errorMessage = '';
  late Function _reloadComments;
  final List<Mood> _moods = globals.moods;
  late List<MoodRating> _moodRatings;
  late String _profilePic;

  void initializeRatings() {
    List<MoodRating> result = [];

    for (Mood m in _moods) {
      result.add(MoodRating(m, 0));
    }

    result.sort((a, b) =>
        a.getMood().getMoodName().compareTo(b.getMood().getMoodName()));

    setState(() {
      _moodRatings = result;
    });
  }

  void loadProfilePic() {
    String result = _auth.getProfileImage(40);
    setState(() {
      _profilePic = result;
    });
  }

  @override
  void initState() {
    _movieId = widget.movieId;
    _ffs = widget.ffs;
    _reloadComments = widget.reloadComments;
    initializeRatings();
    loadProfilePic();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key("writeCommentPage"),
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
            child: ListView(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 40,
                          width: 40,
                          child: FloatingActionButton(
                            shape: const CircleBorder(),
                            child: ClipOval(
                                child: Image.network(
                              _profilePic,
                              fit: BoxFit.cover,
                            )),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      Profile(userId: _auth.getCurrentUid()!),
                                ),
                              );
                            },
                          ),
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
                          Padding(
                            padding: const EdgeInsets.only(right: 20.0),
                            child: TextFormField(
                              key: const Key('commentBox'),
                              minLines: 10,
                              maxLines: 20,
                              maxLength: 1000,
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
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
                                fillColor:
                                    const Color.fromRGBO(146, 56, 114, 1),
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
                                  borderSide: const BorderSide(
                                      color: Colors.transparent),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                      color: Colors.transparent),
                                ),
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
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8.0, 20, 8.0, 35),
                  child: Container(
                    color: const Color(0xff923872),
                    height: 3.5,
                  ),
                ),
                SizedBox(
                  key: const Key("moodSlider"),
                  height: MediaQuery.of(context).size.height * 0.3,
                  child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (BuildContext context, index) {
                      return SliderTheme(
                        data: SliderThemeData(
                          inactiveTrackColor: Color(
                                  _moodRatings[index].getMood().getDarkColor())
                              .withOpacity(0.8),
                          thumbColor: Color(
                              _moodRatings[index].getMood().getLightColor()),
                          activeTrackColor: Color(_moodRatings[index]
                                  .getMood()
                                  .getMediumColor())
                              .withOpacity(0.9),
                          disabledActiveTrackColor: Colors.white,
                          thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 21),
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
                                    _moodRatings[index].setRating(newRating))),
                            Text(
                              _moodRatings[index].getMood().getMoodName(),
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
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: ElevatedButton(
                    key: const Key("createCommentButton"),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width * 0.1,
                          MediaQuery.of(context).size.width * 0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      backgroundColor: const Color.fromRGBO(146, 56, 114, 1),
                    ),
                    child: const Icon(Icons.check_rounded),
                    onPressed: () async {
                      if (_comment.isEmpty) {
                        setState(() {
                          _errorMessage = 'Enter a valid comment';
                        });
                      } else {
                        _ffs.addComment(_comment, _movieId,
                            _auth.getCurrentUid()!, _moodRatings);
                        print(await _ffs.getMovieRatings(_movieId));
                        _reloadComments();

                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
