import 'package:flutter/material.dart';

import '../screens/authentication/wrapper.dart';
import '../screens/profile.dart';
import '../services/auth_service.dart';

class Header extends StatelessWidget implements PreferredSizeWidget {
  final AuthService _auth;
  final double height = 90;
  final bool includeBackButton;

  const Header({Key? key, required AuthService auth, this.includeBackButton = true})
      : _auth = auth, super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      elevation: 0,
      centerTitle: true,
      toolbarHeight: height,
      flexibleSpace: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            includeBackButton
                ? IconButton(
                    color: Colors.white,
                    icon: const Icon(Icons.arrow_back_ios_new),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  )
                : IconButton(
                    color: Colors.white,
                    icon: const Icon(Icons.more_horiz),
                    onPressed: () {
                      //TODO: Options (?)
                    },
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
                key: const Key("loginButton"),
                iconSize: 20,
                padding: EdgeInsets.zero,
                icon: Image.asset('./assets/images/avatar.png'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => _auth.isLoggedIn()
                          ? const Profile()
                          : const AuthWrapper(auth: _auth),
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
