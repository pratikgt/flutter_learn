//make a class (faculty) with properties fName, LName, Salary .
//calculate annual salary, display name.

class Faculty {
  final String _FName;
  final String _LName;
  final String _Department;
  final double _salary;

  Faculty(this._FName, this._LName, this._Department, this._salary);

  void displayFullName() {
    print("Full Name: $_FName $_LName");
  }

  double calculateAnnualSalary() {
    return _salary * 12;
  }
}

void main() {
  Faculty prof = Faculty("John", "Doe", "Computer Science", 3000.0);
  prof.displayFullName();
  print("Annual Salary: \$${prof.calculateAnnualSalary()}");

  Faculty lecturer = Faculty("Jane", "Smith", "Mathematics", 2500.0);
  lecturer.displayFullName();
  print("Annual Salary: \${lecturer.calculateAnnualSalary()}");
}
