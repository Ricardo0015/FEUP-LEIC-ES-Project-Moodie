import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moodie/services/auth_service.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/screens/authentication/login.dart';
import 'package:moodie/common/header.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:moodie/firebase_options.dart';
import 'package:flutter_driver/driver_extension.dart';

void main() {
  group('Header', () {
    testWidgets('clicking on unknown profile icon redirects to login page', (
        WidgetTester tester) async {
      // Build the Header widget
      final auth = AuthService();
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          appBar: Header(auth: auth),
          body: Container(),
        ),
      ));
      await tester.pumpWidget(Header(auth: auth));
      await tester.tap(find.byType(Image));
      // Verify that we're on the home page and not logged in
      expect(find.byType(Profile), findsOneWidget);
      expect(find.byType(Login), findsOneWidget);

      // Tap the unknown profile icon
      await tester.tap(find.byIcon(Icons.account_circle));
      await tester.pump();

      // Verify that we're now on the login page
      expect(find.byType(Login), findsOneWidget);;
      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.byType(ElevatedButton), findsOneWidget);
    });
  });

  group('Login', () {
    testWidgets(
        'Connecting to account', (WidgetTester tester) async {
      // Build the Login widget
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Login(
            toggleView: () {},
          ),
        ),
      ));

      // Verify that the initial state is correct
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);

      // Enter text in the email and password fields
      await tester.enterText(find.byKey(Key('emailField')), 'test@example.com');
      await tester.enterText(find.byKey(Key('passwordField')), 'testpassword');

      // Verify that the text was entered correctly
      expect(find.text('test@example.com'), findsOneWidget);
      expect(find.text('testpassword'), findsOneWidget);
    });
    testWidgets(
        'entering invalid email/password redirects to unsuccessful login page', (
        WidgetTester tester) async {
// Build the Login widget
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Login(
            toggleView: () {},
          ),
        ),
      ));
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);

      // Enter an invalid username and password
      await tester.enterText(find.byKey(Key('emailField')), 'email@email.com');
      await tester.enterText(find.byKey(Key('passwordField')), 'testpassword');

      // Submit the login form
      await tester.tap(find.byKey(Key("submitLoginButton")));
      await tester.pump();
      expect(find.text('email@emai.com'), findsOneWidget);
      expect(find.text('testpassword'), findsOneWidget);

      // Verify that we're now on the unsuccessful login page
      expect(find.text('An error occurred. Please try again'), findsOneWidget);
      expect(find.text('All the fields must be filled'),
          findsOneWidget);
    });
  });
}
