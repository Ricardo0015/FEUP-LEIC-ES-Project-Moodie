import 'package:flutter/material.dart';
import 'package:moodie/screens/authentication/login.dart';
import 'package:moodie/screens/authentication/register.dart';

class LoginRegisterWrapper extends StatefulWidget {
  const LoginRegisterWrapper({Key? key}) : super(key: key);

  @override
  State<LoginRegisterWrapper> createState() => _LoginRegisterWrapperState();
}

class _LoginRegisterWrapperState extends State<LoginRegisterWrapper> {
  bool showLogin = true;

  void toggleView() {
    setState(() {
      showLogin = !showLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return showLogin ? Login(toggleView: toggleView) : Register(toggleView: toggleView);
  }
}
