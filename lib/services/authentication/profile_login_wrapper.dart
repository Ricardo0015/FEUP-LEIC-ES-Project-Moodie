import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/services/authentication/login_register_wrapper.dart';
import 'package:provider/provider.dart';

class ProfileLoginWrapper extends StatelessWidget {
  const ProfileLoginWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<User?>(context);

    return user == null ? const LoginRegisterWrapper() : Profile(userId: user.uid);
  }
}
