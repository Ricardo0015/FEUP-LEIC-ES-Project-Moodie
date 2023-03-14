import 'package:flutter/material.dart';
import 'package:moodie/services/authService.dart';

class Login extends StatefulWidget {
  final Function toggleView;

  const Login({Key? key, required this.toggleView}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final AuthService _auth = AuthService();

  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: <Widget>[
          const SizedBox(height: 20.0),
          TextFormField(
            onChanged: (val) {
              setState(() => email = val);
            },
          ),
          const SizedBox(height: 20.0),
          TextFormField(
            onChanged: (val) {
              setState(() => password = val);
            },
            obscureText: true,
          ),
          const SizedBox(height: 20.0),
          ElevatedButton(
            onPressed: () async {},
            child: const Text('Sign In'),
          ),
          const SizedBox(height: 20.0),
          ElevatedButton(
            onPressed: () async {
              widget.toggleView();
            },
            child: const Text('Login'),
          )
        ],
      ),
    );
  }
}
