import 'package:flutter/material.dart';

import '../../services/authService.dart';

class Register extends StatefulWidget {
  final Function toggleView;

  const Register({Key? key, required this.toggleView}) : super(key: key);

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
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
            child: const Text('Register'),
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
