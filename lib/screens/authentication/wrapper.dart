import 'package:flutter/material.dart';
import 'package:moodie/screens/authentication/login.dart';
import 'package:moodie/screens/authentication/register.dart';
import 'package:moodie/services/auth_service.dart';

class AuthWrapper extends StatefulWidget {
  final AuthService auth;

  const AuthWrapper({Key? key, required this.auth}) : super(key: key);

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool showLogin = true;
  late AuthService _auth;

  void toggleView() {
    setState(() => showLogin = !showLogin);
  }

  @override
  void initState() {
    super.initState();
    _auth = widget.auth;
  }

  @override
  Widget build(BuildContext context) {
    return showLogin
        ? Login(toggleView: toggleView, auth: _auth)
        : Register(toggleView: toggleView, auth: _auth);
  }
}
