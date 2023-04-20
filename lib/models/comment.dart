class Comment{
  late String _id;
  late String _comment;
  late int _movieID;
  late String _userID;

  Comment(String id, String comment, int movieID, String userID) {
    this._id = id;
    this._comment = comment;
    this._movieID = movieID;
    this._userID = userID;
  }

  String getID(){return id;}
  String getComment(){return comment;}
  int getMovieID(){return movieID;}
  String getUserID(){return userID;}

  void printCommentInfo(){
    print('$id \n $_comment \n $_movieID \n $_userID \n');
  }

  String get userID => _userID;

  int get movieID => _movieID;

  String getComment(){return _comment;}

  String get id => _id;
}