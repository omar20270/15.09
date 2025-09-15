//  Q2
//  Create a class Car with private fields _brand and _year.
//- Add setters that reject empty brand names and years less than 1886 (first car invention).
//- Add getters for both.
//- In main(), demonstrate creating two car objects (one valid, one invalid input).


class Car{
  String _brand;
  int _year;
  Car(this._brand,this._year);
  String get brand=>_brand;
  int get year=>_year;
  set brand(String brand){
    if(brand.isEmpty){
      print('Invalid brand name');
    }else{
      _brand=brand;
    }
  }
  set year(int year){
    if(year<1886){
      print('Invalid year');
    }else{
      _year=year;
    }
  }
}
void main(){
  Car car1= Car('BMW', 2022);
  print(car1.brand);
  print(car1.year);
  Car car2= Car('',1800);
  car2.brand='';
  car2.year=1800;
}