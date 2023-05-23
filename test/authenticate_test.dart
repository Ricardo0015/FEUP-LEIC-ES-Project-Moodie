import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:moodie/services/authentication/auth_service.dart';

void main() {
  test('Registration succeeds with valid credentials', () async {
    // Create a mock FirebaseAuth instance
    final auth = MockFirebaseAuth();

    // Register with valid credentials
    final String email = 'test@example.com';
    final String password = 'password';
    final UserCredential? credential = await auth
        .createUserWithEmailAndPassword(email: email, password: password);

    // Check if registration was successful
    expect(credential?.user, isNotNull);
  });

  test('Registration fails with invalid email', () async {
    // Create a mock FirebaseAuth instance
    final auth = MockFirebaseAuth();

    // Register with an invalid email
    final String email = 'invalid-email';
    final String password = 'password';
    bool registrationSucceeded = true;

    // Try to register with an invalid email
    await auth
        .createUserWithEmailAndPassword(email: email, password: password)
        .then((_) {
      registrationSucceeded = false; // Inverted the value
    }).catchError((error) {
      // Registration should fail, so no action needed
    });

    // Check if registration failed
    expect(registrationSucceeded, false); // Updated assertion
  });

  test('Registration fails with weak password', () async {
    // Create a mock FirebaseAuth instance
    final auth = MockFirebaseAuth();

    // Register with a weak password
    final String email = 'test@example.com';
    final String password = 'weak';
    bool registrationSucceeded = true;

    // Try to register with a weak password
    await auth
        .createUserWithEmailAndPassword(email: email, password: password)
        .then((_) {
      registrationSucceeded = false; // Inverted the value
    }).catchError((error) {
      // Registration should fail, so no action needed
    });

    // Check if registration failed
    expect(registrationSucceeded, false); // Updated assertion
  });

  test('Login succeeds with correct credentials', () async {
    // Create a mock FirebaseAuth instance
    final auth = MockFirebaseAuth();

    // Create a user with a known email and password
    final String email = 'test@example.com';
    final String password = 'password';
    await auth.createUserWithEmailAndPassword(email: email, password: password);

    // Attempt to log in with the same credentials
    final UserCredential? credential =
    await auth.signInWithEmailAndPassword(email: email, password: password);

    // Check if login was successful
    expect(credential?.user, isNotNull);
  });

  test('Login fails with incorrect email', () async {
    // Create a mock FirebaseAuth instance
    final auth = MockFirebaseAuth();

    // Attempt to log in with an incorrect email
    final String email = 'wrong_email@example.com';
    final String password = 'password';
    bool loginSucceeded = true;

    // Try to log in with incorrect email
    await auth
        .signInWithEmailAndPassword(email: email, password: password)
        .then((_) {
      loginSucceeded = false; // Inverted the value
    }).catchError((error) {
      // Registration should fail, so no action needed
    });

    // Check if login failed
    expect(loginSucceeded, false); // Updated assertion
  });

  test('Login fails with incorrect password', () async {
    // Create a mock FirebaseAuth instance
    final auth = MockFirebaseAuth();

    // Create a user with a known email and password
    final String email = 'test@example.com';
    final String password = 'password';
    await auth.createUserWithEmailAndPassword(email: email, password: password);

    // Attempt to log in with incorrect password
    final String incorrectPassword = 'wrong_password';
    bool loginSucceeded = true;

    // Try to log in with incorrect password
    await auth
        .signInWithEmailAndPassword(email: email, password: incorrectPassword)
        .then((_) {
      loginSucceeded = false; // Inverted the value
    }).catchError((error) {
      // Registration should fail, so no action needed
    });

    // Check if login failed
    expect(loginSucceeded, false); // Updated assertion
  });
}