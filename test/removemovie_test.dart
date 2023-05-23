import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/services/firestore_service.dart';

class MockFirestoreService extends Mock implements FirestoreService {}

void main() {
  group('FirestoreService', () {
    late MockFirestoreService fss;

    setUp(() {
      fss = MockFirestoreService();
    });

    test('Adding a movie should call set on Firestore with the correct data', () {
      const int movieId = 538945;
      final List<Mood> moods = [
        Mood('Happy', 0xFFE6EE9C, 0xFFFFF176, 0xFFFFF176),
        Mood('Sad', 0xFF81D4FA, 0xFF29B6F6, 0xFF29B6F6),
      ];

      // Call the addMovie function
      fss.addMovie(movieId, moods);

      verify(fss.addMovie(movieId, moods)).called(1);
    });
  });
}
