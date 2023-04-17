class Comment{
  late String id;
  late String comment;
  late List<int> moods;
  late String movieID;
  late String userID;

  Comment(String id, String comment, int mood1, int mood2, int mood3, int mood4, int mood5, String movieID, String userID) {
    this.id = id;
    this.comment = comment;
    this.moods = [mood1, mood2, mood3, mood4, mood5];
    this.movieID = movieID;
    this.userID = userID;
  }

  void printCommentInfo(){
    print('$id \n $comment \n $movieID \n $userID \n');
  }
}