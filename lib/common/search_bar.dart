import 'package:flutter/material.dart';
import 'package:moodie/screens/search_results.dart';
import 'package:moodie/services/authentication/auth_service.dart';
import 'package:moodie/services/firestore_service.dart';
import 'package:moodie/services/tmdb_service.dart';

class SearchBar extends StatefulWidget {
  final AuthService auth;
  final TmdbService tmdb;
  final FirestoreService fss;
  final String initialValue;
  final Function? newSearch;

  const SearchBar(
      {Key? key,
      required this.auth,
      required this.tmdb,
      required this.fss,
      this.newSearch,
      this.initialValue = ''})
      : super(key: key);

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  final TextEditingController _controller = TextEditingController();
  late AuthService _auth;
  late TmdbService _tmdb;
  late FirestoreService _fss;

  @override
  void initState() {
    super.initState();
    _auth = widget.auth;
    _tmdb = widget.tmdb;
    _fss = widget.fss;
    _controller.text = widget.initialValue;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 10.0),
      child: SizedBox(
        height: 40,
        child: TextField(
          controller: _controller,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.only(top: 5.0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: const BorderSide(
                width: 0,
                style: BorderStyle.none,
              ),
            ),
            filled: true,
            fillColor: Colors.white,
            hintText: 'Search',
            hintStyle: const TextStyle(
              color: Color.fromRGBO(112, 29, 83, 1),
            ),
            suffixIcon: IconButton(
              icon: const Icon(
                Icons.close,
                color: Color.fromRGBO(112, 29, 83, 1),
              ),
              onPressed: _controller.clear,
            ),
            prefixIcon: IconButton(
              icon: const Icon(
                Icons.search,
                color: Color.fromRGBO(112, 29, 83, 1),
              ),
              onPressed: () {
                if (widget.newSearch != null) {
                  widget.newSearch!(_controller.text);
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SearchResults(
                            auth: _auth,
                            tmdb: _tmdb,
                            fss: _fss,
                            queryInput: _controller.text)),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
