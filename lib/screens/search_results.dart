import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:moodie/common/header.dart';
import 'package:moodie/common/search_bar.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/services/tmdb_service.dart';
import 'package:moodie/screens/movie.dart';
import '../services/auth_service.dart';

class SearchResults extends StatefulWidget {
  final String queryInput;
  final AuthService auth;
  final TmdbService tmdb;
  final FirestoreService fss;

  const SearchResults(
      {Key? key,
      required this.auth,
      required this.tmdb,
      required this.fss,
      required this.queryInput})
      : super(key: key);

  @override
  State<SearchResults> createState() => _SearchResultsState();
}

class _SearchResultsState extends State<SearchResults> {
  List _listMovies = [];
  int _numMovies = 20;
  bool _loading = true;
  late AuthService _auth;
  late TmdbService _tmdb;
  late FirestoreService _fss;
  late String _query;
  final ScrollController _scrollController = ScrollController();

  void _scrollUp() {
    _scrollController.animateTo(_scrollController.position.minScrollExtent,
        duration: const Duration(seconds: 2), curve: Curves.fastOutSlowIn);
  }

  void newSearch(String query) {
    setState(() {
      _query = query;
    });
    loadMovies();
    _scrollUp();
  }

  void loadMovies() async {
    List result = (await widget.tmdb.getMovie(_query))['results'];
    setState(() {
      _listMovies = result;
      _loading = false;
      _numMovies = 20 < _listMovies.length ? 20 : _listMovies.length;
    });
    _listMovies.forEach((element) {
      print(element.toString());
    });
  }

  @override
  void initState() {
    super.initState();
    _auth = widget.auth;
    _tmdb = widget.tmdb;
    _fss = widget.fss;
    _query = widget.queryInput;
    loadMovies();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const CircularProgressIndicator();
    } else {
      return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromRGBO(112, 29, 83, 1),
                Color.fromRGBO(30, 30, 30, 1)
              ]),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: Header(auth: _auth, includeBackButton: true),
          body: Column(
            children: [
              SearchBar(
                  auth: _auth,
                  tmdb: _tmdb,
                  fss: _fss,
                  initialValue: widget.queryInput,
                  newSearch: newSearch),
              Expanded(
                child: CupertinoScrollbar(
                  controller: _scrollController,
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: _numMovies,
                    itemBuilder: (BuildContext context, index) {
                      return Padding(
                        padding:
                            const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 8.0),
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.2,
                          child: Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Movie(
                                          id: _listMovies[index]['id'],
                                          tmdb: _tmdb,
                                          auth: _auth,
                                          fss: _fss)),
                                );
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                        0.2,
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(10.0),
                                          bottomLeft: Radius.circular(10.0)),
                                      child: _listMovies[index]
                                                  ['poster_path'] ==
                                              null
                                          ? Image.asset(
                                              'assets/images/noPreview.jpg')
                                          : Image.network(
                                              'https://image.tmdb.org/t/p/w500${_listMovies[index]['poster_path']}',
                                              fit: BoxFit.fitHeight),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 8.0),
                                            child: Text(
                                              '${_listMovies[index]['title']}',
                                              softWrap: true,
                                              style: const TextStyle(
                                                fontFamily: 'Josefin Sans',
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20,
                                                color: Color.fromRGBO(
                                                    112, 29, 83, 1),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.vertical,
                                              child: Text(
                                                  '${_listMovies[index]['overview']}',
                                                  softWrap: true),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
