//  Q3
//  Create a class Grade with a private field _score.
//- The setter should only accept values 0–100, otherwise print 'Invalid score'.
//- Add a getter and a computed getter isPass that returns true if score ≥ 50.
//- In main(), demonstrate updating the score multiple times and printing results.

class Grade{
  int _score;
  Grade(this._score);
  int get score=>_score;
  set score(int value)=> (value<0 || value>100)? print('Invalid score') : _score=value;
  bool get isPass=>_score>=50;
 
}
void main(){
  Grade grade= Grade(75);
  print(grade.score);
  print(grade.isPass);
  grade.score=45;
  print(grade.score);
  print(grade.isPass);
  grade.score=150;
  print(grade.score);
  print(grade.isPass);
}