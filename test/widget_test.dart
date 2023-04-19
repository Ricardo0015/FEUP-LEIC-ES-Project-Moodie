import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moodie/firebase_options.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/services/auth_service.dart';
import 'package:moodie/screens/profile.dart';
import 'package:moodie/screens/authentication/login.dart';
import 'package:moodie/common/header.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_driver/driver_extension.dart';
import 'package:moodie/main.dart';

void main() async{
  TestWidgetsFlutterBinding.ensureInitialized();
  group('Header', () {
    testWidgets('clicking on unknown profile icon redirects to login page', (tester) async {
      enableFlutterDriverExtension();
      await Firebase.initializeApp();
      runApp(const MyApp());
      final auth = AuthService();
      final header = Header(auth: auth);
      await tester.pumpWidget(header);
      await tester.tap(find.byType(Image));
      // Verify that we're on the home page and not logged in
      expect(find.byType(Profile), findsOneWidget);
      expect(find.byType(Login), findsOneWidget);

      // Tap the unknown profile icon
      await tester.tap(find.byIcon(Icons.account_circle));
      await tester.pump();

      // Verify that we're now on the login page
      expect(find.byType(Login), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.byType(ElevatedButton), findsOneWidget);
    });
  });

  group('Login', ()
  {
    testWidgets(
        'Connecting to account', (WidgetTester tester) async {
      // Verify that the initial state is correct
      expect(find.text('email'), findsOneWidget);
      expect(find.text('password'), findsOneWidget);

      // Enter text in the email and password fields
      await tester.enterText(find.byKey(Key('emailField')), 'test@example.com');
      await tester.enterText(find.byKey(Key('passwordField')), 'testpassword');

      // Verify that the text was entered correctly
      expect(find.text('test@example.com'), findsOneWidget);
      expect(find.text('testpassword'), findsOneWidget);
      await tester.tap(find.byKey(Key('submitLoginButton')));
      await tester.pump();
      expect(find.byWidget(Header(auth: AuthService())), findsOneWidget);
    });
    testWidgets(
        'entering invalid email/password redirects to unsuccessful login page', (
        WidgetTester tester) async {
      expect(find.text('email'), findsOneWidget);
      expect(find.text('password'), findsOneWidget);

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
      expect(find.text('All the fields must be filled'), findsOneWidget);
    });
  });

//  await Firebase.initializeApp(
//    options: DefaultFirebaseOptions.currentPlatform,
//  );


    group('Comment', () {
      test('Comment ID should be "1"', () {
        var comment = Comment("1", "Very good", 7, "40");
        expect(comment.getID(), "1");
      });
      test('Comment text should be "Very good"', (){
        var comment = Comment("1", "Very good", 7, "40");
        expect(comment.getComment(), "Very good");
      });
      test('Comment movieID should be 7"', (){
        var comment = Comment("1", "Very good", 7, "40");
        expect(comment.getMovieID(), 7);
      });
      test('Comment userID should be "40"', (){
        var comment = Comment("1", "Very good", 7, "40");
        expect(comment.getUserID(), "40");
      });
    });

/*
  group('Firestore Service', () async{
    enableFlutterDriverExtension();
    await Firebase.initializeApp();
    runApp(const MyApp());
    final cities = FirebaseFirestore.instance.collection("cities");
    group('Single document', (){
      test('Get the name of a single city', (){
        final docRef = cities.doc("SF");
        docRef.get().then(
            (DocumentSnapshot doc) {
              expect(doc.get("name"), "San Francisco");
            },
          onError: (e) => print("Error getting document: $e"),
        );
      });
    });
  });
 */
}
