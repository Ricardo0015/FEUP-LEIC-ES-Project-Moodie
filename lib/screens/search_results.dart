import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:moodie/common/header.dart';
import 'package:moodie/common/search_bar.dart';
import 'package:moodie/services/tmdb_service.dart';

import '../services/auth_service.dart';

class SearchResults extends StatefulWidget {
  final String queryInput;
  final AuthService auth;
  final TmdbService tmdb;

  const SearchResults(
      {Key? key,
      required this.auth,
      required this.tmdb,
      required this.queryInput})
      : super(key: key);

  @override
  State<SearchResults> createState() => _SearchResultsState();
}

class _SearchResultsState extends State<SearchResults> {
  List _listMovies = [];
  bool _loading = true;
  late AuthService _auth;
  late TmdbService _tmdb;

  void loadMovies() async {
    _listMovies = (await widget.tmdb.getMovie(widget.queryInput))['results'];
    setState(() {
      _loading = false;
    });
    print(_listMovies.toString());
  }

  @override
  void initState() {
    super.initState();
    _auth = widget.auth;
    _tmdb = widget.tmdb;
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
          appBar: Header(auth: _auth),
          body: Column(
            children: [
              SearchBar(auth: _auth, tmdb: _tmdb, initialValue: widget.queryInput),
              Expanded(
                child: CupertinoScrollbar(
                  child: ListView.builder(
                    itemCount: 20,
                    itemBuilder: (BuildContext context, index) {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 8.0),
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.2,
                          child: Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: InkWell(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height * 0.2,
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(10.0),
                                          bottomLeft: Radius.circular(10.0)),
                                      child: Image.network(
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
                                            padding:
                                                const EdgeInsets.only(bottom: 8.0),
                                            child: Text(
                                              '${_listMovies[index]['title']}',
                                              softWrap: true,
                                              style: const TextStyle(
                                                fontFamily: 'Josefin Sans',
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20,
                                                color: Color.fromRGBO(112, 29, 83, 1),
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
