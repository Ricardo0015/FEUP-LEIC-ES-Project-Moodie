import 'package:flutter/material.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/services/authentication/auth_service.dart';
import 'package:moodie/services/firestore_service.dart';

class WriteComment extends StatefulWidget {
  final FirestoreService ffs;
  final AuthService auth;
  final int movieId;
  final Function reloadComments;

  const WriteComment(
      {Key? key, required this.auth, required this.movieId, required this.ffs, required this.reloadComments})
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
              child: Row(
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
            ),
          )),
    );
  }
}
