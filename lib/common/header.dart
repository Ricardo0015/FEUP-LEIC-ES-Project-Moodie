import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:moodie/services/authentication/auth_service.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:provider/provider.dart';
import '../services/authentication/profile_login_wrapper.dart';

class Header extends StatefulWidget implements PreferredSizeWidget {
  final double height = 90;
  final bool includeBackButton;

  const Header({Key? key, this.includeBackButton = true}) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  State<Header> createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  final AuthService _auth = AuthService();
  final FirestoreService _fss = FirestoreService();
  late double _height;
  late bool _includeBackButton;
  String _profilePic = 'https://cdn.iconscout.com/icon/free/png-256/free-avatar-370-456322.png?f=webp';


  @override
  void initState() {
    _height = widget.height;
    _includeBackButton = widget.includeBackButton;
    super.initState();
  }

  void loadProfilePic(String uid) async {
    String result = await _auth.getProfileImageWithUID(40, uid);
    setState(() {
      _profilePic = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<User?>(context);

    return AppBar(
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      elevation: 0,
      centerTitle: true,
      toolbarHeight: _height,
      flexibleSpace: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _includeBackButton
                ? IconButton(
              color: Colors.white,
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: () {
                Navigator.pop(context);
              },
            )
                : const SizedBox(width: 25),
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
              child: FloatingActionButton(
                key: const Key("loginButton"),
                shape: const CircleBorder(),
                child: ClipOval(
                    child: Image.network(_auth.getProfileImageWithEmail(40, user?.email),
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
          ],
        ),
      ),
    );
  }
}
