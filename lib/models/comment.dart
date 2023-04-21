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

  String getID(){return _id;}
  String getComment(){return _comment;}
  int getMovieID(){return _movieID;}
  String getUserID(){return _userID;}

  void printCommentInfo(){
    print('$_id \n $_comment \n $_movieID \n $_userID \n');
  }
}