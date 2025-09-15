// Q5
//  Create a class Book with private fields _title and _pages.
//- Add setters: reject empty titles and pages ≤ 0.
//- Add a getter title and a computed getter readingTime that assumes 2 minutes per page.
//- In main(), create a book, print its title and estimated reading time.

class Book{
  String _title;
  int _pages;
  Book(this._title,this._pages);
  String get title=>_title;
  int get pages=>_pages;
  set title(String title){
    if(title.isEmpty){
      print('Invalid title');
    }else{
      _title=title;
    }
  }
  set pages(int pages){
    if(pages<=0){
      print('Invalid pages');
    }else{
      _pages=pages;
    }
  }
  int get readingTime=>_pages*2;
}
void main(){
  Book book= Book('The Alchemist', 197);
  print(book.title);
  print(book.readingTime);
  book.title='';
  book.pages=-5;
}
