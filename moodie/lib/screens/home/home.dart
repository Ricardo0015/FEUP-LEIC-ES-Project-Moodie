import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: <Widget>[
          SizedBox(height: 20.0),
          TextFormField(
            onChanged: (val) {

            },
          ),
          SizedBox(height: 20.0),
          TextFormField(
            onChanged: (val) {},
            obscureText: true,
          ),
          SizedBox(height: 20.0),
          ElevatedButton(
            onPressed: () async {},
            child: Text('Sign In'),
          )
        ],
      ),
    );
  }
}
