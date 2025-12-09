// parent class -> super
class faculty {
  // properties
  final String fname;
  final String lname;
  final String department;

  faculty({required this.fname, required this.lname, required this.department});

  void displayFullname() {
    print('Full Name: $fname $lname');
  }

  double calculateAnnualSalary() {
    return 0;
  }
}

//parent -> child
// child class / base class
class FullTimeFaculty extends faculty {
  final double salary;

  FullTimeFaculty({
    required super.fname,
    required super.lname,
    required super.department,
    required this.salary,
  });

  //Polymorphism
  @override
  double calculateAnnualSalary() {
    return salary * 12;
  }
}

class PartTimeFaculty extends faculty {
  final double hourlySal;
  final int noOfDays;

  PartTimeFaculty({
    required super.fname,
    required super.lname,
    required super.department,
    required this.hourlySal,
    required this.noOfDays,
  });
  //Polymorphism
  @override
  double calculateAnnualSalary() {
    return hourlySal * noOfDays * 12;
  }
}

void main() {
  //full time faculty
  FullTimeFaculty fullTimeFaculty = FullTimeFaculty(
    fname: 'Probs',
    lname: 'Shrestha',
    department: 'CS',
    salary: 30000.0,
  );

  fullTimeFaculty.displayFullname();
  print(fullTimeFaculty.calculateAnnualSalary());

  //Part time faculty

  PartTimeFaculty partTimeFaculty = PartTimeFaculty(
    fname: 'Ankit',
    lname: 'Thapa',
    department: 'CyberSecurity',
    hourlySal: 500.0,
    noOfDays: 20,
  );
  partTimeFaculty.displayFullname();
  print(partTimeFaculty.calculateAnnualSalary());
}
