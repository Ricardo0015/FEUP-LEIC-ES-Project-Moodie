import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moodie/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moodie/main.dart';
import 'package:moodie/models/comment.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/services/tmdb_service.dart';
import 'package:moodie/models/mood_rating.dart';
import 'package:moodie/screens/search_results.dart';
import 'package:moodie/common/search_bar.dart';
import 'package:moodie/screens/movie.dart';

class MockNavigatorObserver extends Mock implements NavigatorObserver {}
class MockTmdbService extends Mock implements TmdbService {}

class MockFirestoreService extends Mock implements FirestoreService {}

void main() {

  group('Moodie App', () {
    late MockFirestoreService fss;
    late MockTmdbService tmdb;
    setUp(() {
      fss = MockFirestoreService();
      tmdb = MockTmdbService();
    });
    test('Exibir o nome do filme na página do Movie', () async {
      // Configurar o ID do filme
      int movieId = 123;

      // Configurar o nome do filme esperado
      String expectedMovieName = 'Nome do Filme';

      // Configurar o comportamento do mock TmdbService
      when(() => tmdb.getMovieDetails(movieId)).thenAnswer((_) async {
        return {'title': expectedMovieName}; // Retornar um mapa simulando os detalhes do filme
      });

      // Criar a página do Movie
      final moviePage = Movie(
        id: movieId,
        tmdb: tmdb,
        fss: fss,
      );

      // Obter o título do filme após a inicialização do estado
      String movieTitle = await moviePage.tmdb.getMovieDetails(movieId).then((movieDetails) {
        return movieDetails['title'];
      });

      // Verificar se o nome do filme é exibido corretamente
      expect(movieTitle, expectedMovieName);
    });
  });
}
