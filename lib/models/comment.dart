class Comment{
  late String id;
  late String comment;
  late String movieID;
  late String userID;

  Comment(String id, String comment, String movieID, String userID) {
    this.id = id;
    this.comment = comment;
    this.movieID = movieID;
    this.userID = userID;
  }

  void printCommentInfo(){
    print('$id \n $comment \n $movieID \n $userID \n');
  }
}