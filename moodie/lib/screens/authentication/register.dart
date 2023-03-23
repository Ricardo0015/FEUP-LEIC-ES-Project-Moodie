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
  final _formKey = GlobalKey<FormState>();

  String email = '';
  String password = '';
  String confirmPassword = '';

  //TextEditingController userNameController = TextEditingController();
  //TextEditingController passwordController = TextEditingController();

  bool showErrorText = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [
        Color(0xff6F1C54),
        Color(0xff6F1C54),
        Color(0xff4A1D3A),
        Color(0xff281E26),
      ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0.0,
            leading: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: IconButton(
                color: const Color(0xffCEB846),
                icon: const Icon(Icons.arrow_back_ios_new),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.1,
                ),
                Container(
                  margin:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 50),
                  height: MediaQuery.of(context).size.height * 0.35,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: const Color(0xff6F1C54),
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Center(
                            child: Text(
                              'SIGN UP',
                              style: TextStyle(
                                  fontFamily: 'Josefin Sans',
                                  fontSize: 32,
                                  color: Color(0xffCEB846),
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 18.0),
                            child: Text(
                              'username:',
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            height: 45,
                            child: TextFormField(
                              onChanged: (val) {
                                setState(() => email = val);
                              },
                              //controller: userNameController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Enter a valid email';
                                }
                                return null;
                              },
                              //controller: userNameController,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.all(0),
                                prefixIcon: const Icon(
                                  Icons.person_outline,
                                  color: Color(0xff6F1C54),
                                ),
                                fillColor: Colors.white,
                                filled: true,
                                border: InputBorder.none,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide:
                                      const BorderSide(color: Colors.white),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(
                                      color: Color(0xffE3E3E3)),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 18.0),
                            child: Text(
                              'password:',
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            height: 45,
                            child: TextFormField(
                              onChanged: (val) {
                                setState(() => password = val);
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Enter a valid password';
                                } else if (value.length < 8) {
                                  return 'Enter a password that is at least 8 characters long';
                                }
                                return null;
                              },
                              obscureText: true,
                              //controller: userNameController,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.all(0),
                                prefixIcon: const Icon(
                                  Icons.lock_outline,
                                  color: Color(0xff6F1C54),
                                ),
                                fillColor: Colors.white,
                                filled: true,
                                border: InputBorder.none,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide:
                                      const BorderSide(color: Colors.white),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                      color: Color(0xffE3E3E3)),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 18.0),
                            child: Text(
                              'confirm password:',
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            height: 45,
                            child: TextFormField(
                              onChanged: (val) {
                                setState(() => confirmPassword = val);
                              },
                              obscureText: true,
                              //controller: userNameController,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.all(0),
                                prefixIcon: const Icon(
                                  Icons.lock_outline,
                                  color: Color(0xff6F1C54),
                                ),
                                fillColor: Colors.white,
                                filled: true,
                                border: InputBorder.none,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide:
                                      const BorderSide(color: Colors.white),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                      color: Color(0xffE3E3E3)),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          showErrorText && password != confirmPassword
                              ? const Text(
                                  'This password does not match ',
                                  style: TextStyle(
                                    color: Color(0xffCEB846),
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 10,
                                  ),
                                )
                              : const SizedBox(),
                          const SizedBox(
                            height: 11,
                          ),
                          showErrorText && password == email
                              ? const Text(
                                  'This username is already in use',
                                  style: TextStyle(
                                    color: Color(0xffCEB846),
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 10,
                                  ),
                                )
                              : const SizedBox(),
                          const SizedBox(
                            height: 11,
                          ),
                          showErrorText &&
                                  password == confirmPassword &&
                                  password.length < 8
                              ? const Text(
                                  'This password is too short',
                                  style: TextStyle(
                                    color: Color(0xffCEB846),
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 10,
                                  ),
                                )
                              : const SizedBox(),
                          const SizedBox(
                            height: 11,
                          ),
                          Center(
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: const Color(0xffCEB846),
                              ),
                              child: IconButton(
                                  icon: const Icon(Icons.shortcut),
                                  color: Colors.white,
                                  onPressed: () {
                                    setState(() {
                                      showErrorText = !showErrorText;
                                    });
                                  }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
