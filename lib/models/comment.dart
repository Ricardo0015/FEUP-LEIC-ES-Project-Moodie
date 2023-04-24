class Comment{
  late String _id;
  late String _comment;
  late List<int> _moods;
  late int _movieID;
  late String _userID;

  Comment(String id, String comment, int mood1, int mood2, int mood3, int mood4, int mood5, int movieID, String userID) {
    this._id = id;
    this._comment = comment;
    this._moods = [mood1, mood2, mood3, mood4, mood5];
    this._movieID = movieID;
    this._userID = userID;
  }

  String getID(){return _id;}
  String getComment(){return _comment;}
  List<int> getMoods(){return _moods;}
  int getMovieID(){return _movieID;}
  String getUserID(){return _userID;}

  void printCommentInfo(){
    print('$_id \n $_comment \n $_movieID \n $_userID \n');
  }
}