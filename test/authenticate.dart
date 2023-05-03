//to test this unit test, put this in file widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:moodie/firebase_options.dart';
import 'package:moodie/main.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async {
  setUpAll (() async {
    // Set up Firebase app
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  });

  // Create mock user for tests
  final MockUser mockUser = MockUser(
    uid: '123',
    email: 'example@test.com',
  );

  // Create mock auth instance
  final MockFirebaseAuth mockAuth = MockFirebaseAuth(
    mockUser: mockUser,
  );

  Widget makeTestableWidget({required Widget child}) {
    return MaterialApp(
      home: child,
    );
  }

  testWidgets('Login redirects to login page', (WidgetTester tester) async {
    await tester.pumpWidget(makeTestableWidget(child: const MyApp()));

    expect(find.byIcon(Icons.person_outline), findsOneWidget);
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Check profile redirects to profile page',
          (WidgetTester tester) async {
        // Log in first
        final UserCredential userCredential = await mockAuth.signInWithEmailAndPassword(
            email: 'example@test.com', password: 'password');
        final User? user = userCredential.user;

        await tester.pumpWidget(makeTestableWidget(child: MyApp(user: user)));

        expect(find.byIcon(Icons.person), findsOneWidget);
        await tester.tap(find.byIcon(Icons.person));
        await tester.pumpAndSettle();

        expect(find.text('My Profile'), findsOneWidget);
      });

  testWidgets('Login fails with incorrect username',
          (WidgetTester tester) async {
        await tester.pumpWidget(makeTestableWidget(child: const MyApp()));

        expect(find.byIcon(Icons.person_outline), findsOneWidget);
        await tester.tap(find.byIcon(Icons.person_outline));
        await tester.pumpAndSettle();

        expect(find.text('Login'), findsOneWidget);

        await tester.enterText(find.byKey(const ValueKey('username')), 'incorrect');
        await tester.enterText(find.byKey(const ValueKey('password')), 'password');
        await tester.tap(find.byType(ElevatedButton));
        await tester.pumpAndSettle();

        expect(find.text('Unsuccessful Login'), findsOneWidget);
      });

  testWidgets('Login fails with incorrect password',
          (WidgetTester tester) async {
        await tester.pumpWidget(makeTestableWidget(child: const MyApp()));

        expect(find.byIcon(Icons.person_outline), findsOneWidget);
        await tester.tap(find.byIcon(Icons.person_outline));
        await tester.pumpAndSettle();

        expect(find.text('Login'), findsOneWidget);

        await tester.enterText(find.byKey(const ValueKey('username')), 'example@test.com');
        await tester.enterText(find.byKey(const ValueKey('password')), 'incorrect');
        await tester.tap(find.byType(ElevatedButton));
        await tester.pumpAndSettle();

        expect(find.text('Unsuccessful Login'), findsOneWidget);
      });
}