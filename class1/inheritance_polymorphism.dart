class Categ {
  final String fulln;
  final String lastn;
  final String depart;

  Categ({required this.fulln, required this.lastn, required this.depart});
}

void displayname() {
  print('Full name: $fulln $lastn');
}

double calculateAnnualSalary() {
  return 0;
}

class Fulltime extends Categ {
  final double salary;

  Fulltime({
    required super.fulln,
    required super.lastn,
    required super.depart,
    required this.salary,
  });


//polymorphism
@override
double calculateAnnualSalary() {
  return salary * 12;
 }
}


void mian(){
  Categ fulltime= Fulltime(
    fulln: "pratik",
    lastn: "gautam",
    depart: "computing",
    salary: 30000);

}

class Parttime extends Categ{
  final double hourlySal;
  final int noOfdays;

  Parttime({
    required super.fulln,
    required super.lastn,
    required super.depart,
    required this.hourlySal,
    required this.noOfdays,
  });

  @override
  double calculateAnnualSalary(){
    return hourlySal*noOfdays*12;
  }
  void main(){
    Categ partTime=Parttime(fulln: "raaj",
     lastn:"karki",
     depart: "hacking",
     hourlySal: 5,
     noOfdays: 20);
     
     partTime.displayname();
     print(partTime.calculateAnnualSalary());

     Categ fullTime=Fulltime(fulln:,
      lastn: lastn,
       depart: depart,
        salary: )


  }








  ///vehicle ko parent class properties--brand ..module.. year..vehicleid..dailyrate
  ///get details
  ///
  ///calculate cost,parameter--no. of days.
  ///duita child class euta car euta truck
  ///car ma tinta property--no. of seats/ac..fuel type
  ///truck ko property--cargo capacity