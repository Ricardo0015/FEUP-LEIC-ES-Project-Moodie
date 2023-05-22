import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:moodie/common/header.dart';
import 'package:moodie/common/search_bar.dart';
import 'package:moodie/models/mood.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/services/tmdb_service.dart';
import 'package:moodie/screens/movie.dart';
import 'package:moodie/common/loadingpage.dart';
import 'package:moodie/globals.dart' as globals;

class SearchResults extends StatefulWidget {
  final String queryInput;
  final TmdbService tmdb;
  final FirestoreService fss;
  final Mood? filter;

  const SearchResults(
      {Key? key,
      required this.tmdb,
      required this.fss,
      required this.queryInput,
      this.filter})
      : super(key: key);

  @override
  State<SearchResults> createState() => _SearchResultsState();
}

class _SearchResultsState extends State<SearchResults> {
  List _listMovies = [];
  int _numMovies = 20;
  bool _loading = true;
  late TmdbService _tmdb;
  late FirestoreService _fss;
  late String _query;
  final ScrollController _scrollController = ScrollController();
  List<Mood> _moodFilter = [];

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
    setState(() {
      _loading = true;
    });
    List result = (await widget.tmdb.getMovie(_query))['results'];

    setState(() {
      _listMovies = result;
      _loading = false;
      _numMovies = 20 < _listMovies.length ? 20 : _listMovies.length;
    });
    for (var element in _listMovies) {
      print(element.toString());
    }
  }

  void filterResults() async {
    if (_moodFilter.isNotEmpty) {
      List result;
      setState(() {
        _loading = true;
      });

      if (_query.isEmpty) {
        result = (await _fss.getMovieWithMoods(_moodFilter));
      } else {
        result = (await _fss.filterQueryByMoods(_moodFilter, _listMovies));
      }

      setState(() {
        _listMovies = result;
        _numMovies = 30 < _listMovies.length ? 30 : _listMovies.length;
      });
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _tmdb = widget.tmdb;
    _fss = widget.fss;
    _query = widget.queryInput;
    if (widget.filter != null) {
      _moodFilter.add(widget.filter!);
    }
    loadMovies();
    filterResults();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const LoadingPage();
    } else {
      return Container(
        key: const Key("resultsScreen"),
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
          appBar: const Header(),
          body: Column(
            children: [
              SearchBar(
                  tmdb: _tmdb,
                  fss: _fss,
                  initialValue: widget.queryInput,
                  newSearch: newSearch),
              Container(
                width: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(right: 15.0),
                      child: Icon(Icons.filter_alt, color: Colors.white),
                    ),
                    DropdownButton<Mood>(
                      selectedItemBuilder: (_) {
                        return globals.moods
                            .map(
                              (e) => Container(
                                alignment: Alignment.center,
                                child: Text(
                                  e.getMoodName(),
                                  style: const TextStyle(
                                    fontFamily: 'Josefin Sans',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            )
                            .toList();
                      },
                      value: _moodFilter.isEmpty ? null : _moodFilter[0],
                      hint: const Text(
                        "Mood",
                        style: TextStyle(
                          fontFamily: 'Josefin Sans',
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                      items: globals.moods
                          .map<DropdownMenuItem<Mood>>((Mood value) {
                        return DropdownMenuItem(
                          value: value,
                          child: Text(
                            value.getMoodName(),
                            style: const TextStyle(
                              fontFamily: 'Josefin Sans',
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Color.fromRGBO(112, 29, 83, 1),
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (Mood? newValue) {
                        setState(() {
                          _moodFilter.add(newValue!);
                        });
                        filterResults();
                      },
                    ),
                    if (_moodFilter.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: DropdownButton<Mood>(
                          selectedItemBuilder: (_) {
                            return globals.moods
                                .map(
                                  (e) => Container(
                                    alignment: Alignment.center,
                                    child: Text(
                                      e.getMoodName(),
                                      style: const TextStyle(
                                        fontFamily: 'Josefin Sans',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                )
                                .toList();
                          },
                          value:
                              _moodFilter.length != 2 ? null : _moodFilter[1],
                          hint: const Text(
                            "Mood",
                            style: TextStyle(
                              fontFamily: 'Josefin Sans',
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                          items: globals.moods
                              .map<DropdownMenuItem<Mood>>((Mood value) {
                            return DropdownMenuItem(
                              value: value,
                              child: Text(
                                value.getMoodName(),
                                style: const TextStyle(
                                  fontFamily: 'Josefin Sans',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Color.fromRGBO(112, 29, 83, 1),
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (Mood? newValue) {
                            setState(() {
                              _moodFilter.add(newValue!);
                            });
                            filterResults();
                          },
                        ),
                      ),
                    if (_moodFilter.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: IconButton(
                          onPressed: () {
                            setState(() {
                              _moodFilter = [];
                            });
                            loadMovies();
                          },
                          icon: const Icon(
                            Icons.close,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: CupertinoScrollbar(
                  controller: _scrollController,
                  child: ListView.builder(
                    key: const Key("resultsList"),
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
