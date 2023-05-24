import 'package:flutter/material.dart';
import 'package:moodie/common/loadingpage.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/services/authentication/auth_service.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:auto_size_text/auto_size_text.dart';

class ViewComment extends StatefulWidget {
  final FirestoreService ffs;
  final Function reloadComments;
  final Comment comment;

  const ViewComment(
      {Key? key,
      required this.ffs,
      required this.reloadComments,
      required this.comment})
      : super(key: key);

  @override
  State<ViewComment> createState() => _ViewCommentState();
}

class _ViewCommentState extends State<ViewComment> {
  final AuthService _auth = AuthService();
  late FirestoreService _ffs;
  late final Comment _comment;
  String _errorMessage = '';
  late Function _reloadComments;
  late List<MoodRating> _moodRatings;
  bool _editActive = false;
  late bool _isAuthor;
  late String _commentEdited;
  late String _profilePic;
  bool _loading = true;

  deleteCommentPopup(BuildContext context,
      {VoidCallback? yesClick, VoidCallback? noClick}) {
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
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 30),
                  const Text(
                    "Are you sure you want to delete this comment?",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: Color(0xffCEB846),
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 35),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(163, 66, 128, 1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(10.0),
                    child: AutoSizeText(
                      _comment.getComment(),
                      maxLines: 15,
                      minFontSize: 8,
                      stepGranularity: 1,
                      overflow: TextOverflow.visible,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(height: 60),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: yesClick,
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color.fromRGBO(146, 56, 114, 1)),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 10, horizontal: 25),
                            child: Text(
                              "Yes",
                              style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: noClick,
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color.fromRGBO(146, 56, 114, 1)),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 10, horizontal: 25),
                            child: Text(
                              "No",
                              style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void loadProfilePic() async {
    setState(() {
      _loading = true;
    });
    String result =
        await _auth.getProfileImageWithUID(40, _comment.getUserId());
    setState(() {
      _profilePic = result;
      _loading = false;
    });
  }

  @override
  void initState() {
    _ffs = widget.ffs;
    _reloadComments = widget.reloadComments;
    _comment = widget.comment;
    _moodRatings = _comment.getMoodsCopy()
      ..sort((a, b) => a
          .getMood()
          .getMoodName()
          .compareTo(b.getMood().getMoodName())); //Create deep copy of list
    _isAuthor = _auth.getCurrentUid() == _comment.getUserId();
    _commentEdited = _comment.getComment();
    loadProfilePic();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if(_loading) return const LoadingPage();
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
                                      Profile(userId: _comment.getUserId()),
                                ),
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: ElevatedButton(
                            key: const Key("returnButton"),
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
                              key: const Key('editCommentBox'),
                              initialValue: _comment.getComment(),
                              enabled: _editActive,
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
                                setState(() => _commentEdited = val);
                                setState(() {
                                  _errorMessage = '';
                                });
                              },
                              decoration: InputDecoration(
                                errorStyle: const TextStyle(height: 0),
                                contentPadding: const EdgeInsets.all(10.0),
                                fillColor: _editActive || !_isAuthor
                                    ? const Color.fromRGBO(146, 56, 114, 1)
                                    : const Color.fromRGBO(84, 23, 63, 1),
                                filled: true,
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
                                disabledBorder: OutlineInputBorder(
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
                          _isAuthor
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    if (!_editActive)
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8.0),
                                        child: TextButton.icon(
                                          style: TextButton.styleFrom(
                                              foregroundColor:
                                                  const Color(0xffCFB942),
                                              textStyle: const TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'Inter')),
                                          onPressed: () {
                                            setState(() {
                                              _editActive = true;
                                            });
                                          },
                                          icon: const Icon(
                                            Icons.create_rounded,
                                          ),
                                          label: const Text("Edit"),
                                        ),
                                      ),
                                    TextButton.icon(
                                      style: TextButton.styleFrom(
                                          foregroundColor:
                                              const Color(0xffCFB942),
                                          textStyle: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'Inter')),
                                      onPressed: () {
                                        deleteCommentPopup(context,
                                            yesClick: () {
                                          if (_comment.getUserId() !=
                                              _auth.getCurrentUid()) {
                                            setState(() {
                                              _errorMessage =
                                                  'You are not authorized to delete this comment';
                                            });
                                            return;
                                          }
                                          _ffs.deleteComment(widget.comment);
                                          _reloadComments();
                                          Navigator.pop(context);
                                          Navigator.pop(context);
                                        }, noClick: () {
                                          Navigator.pop(context);
                                        });
                                      },
                                      icon: const Icon(
                                        Icons.delete_rounded,
                                      ),
                                      label: const Text("Delete"),
                                    ),
                                  ],
                                )
                              : const Text(''),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8.0, 10, 8.0, 35),
                  child: Container(
                    color: const Color(0xff923872),
                    height: 3.5,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.3,
                  child: ListView.builder(
                      itemCount: 5,
                      itemBuilder: (BuildContext context, index) {
                        return SliderTheme(
                          data: SliderThemeData(
                            disabledInactiveTrackColor: Color(
                                _moodRatings[index].getMood().getDarkColor()),
                            disabledThumbColor: Color(
                                _moodRatings[index].getMood().getMediumColor()),
                            disabledActiveTrackColor: Color(
                                _moodRatings[index].getMood().getLightColor()),
                            inactiveTrackColor: Color(
                                _moodRatings[index].getMood().getDarkColor()),
                            thumbColor: Color(
                                _moodRatings[index].getMood().getMediumColor()),
                            activeTrackColor: Color(
                                _moodRatings[index].getMood().getLightColor()),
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
                                onChanged: _editActive
                                    ? (newRating) => setState(() =>
                                        _moodRatings[index]
                                            .setRating(newRating))
                                    : null,
                              ),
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
                      }),
                ),
                if (_editActive)
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: _isAuthor
                        ? ElevatedButton(
                            key: const Key("editCommentButton"),
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(
                                  MediaQuery.of(context).size.width * 0.1,
                                  MediaQuery.of(context).size.width * 0.1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              backgroundColor:
                                  const Color.fromRGBO(146, 56, 114, 1),
                              disabledBackgroundColor:
                                  const Color.fromRGBO(84, 23, 63, 1),
                            ),
                            onPressed: _editActive
                                ? () {
                                    if (_commentEdited.isEmpty) {
                                      setState(() {
                                        _errorMessage = 'Enter a valid comment';
                                      });
                                    } else {
                                      _ffs.editComment(_comment, _commentEdited,
                                          _moodRatings);
                                      _reloadComments();
                                      Navigator.pop(context);
                                    }
                                  }
                                : null,
                            child: const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                            ),
                          )
                        : null,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
