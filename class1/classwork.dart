///////////////////////////////////////////////         Question         /////////////////////////////////////////////////////////////////////////
// parent class = vechile properties =id,  brand, model, year, daily, rate .function / methods = get details,
// calculate cost . parameter = no of days  () class : car= no, seat fuel type, truck = cargo capacity,

// Parent class -> main class
class Vehicle {
  // Properties
  final int id;
  final String brand;
  final String model;
  final int year;
  final double dailyRate;

  Vehicle({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.dailyRate,
  });

  void getDetails() {
    print('Vehicle ID: $id');
    print('Brand: $brand');
    print('Model: $model');
    print('Year: $year');
    print('Daily Rate: Rs. $dailyRate');
  }

  // Base method (to be overridden)
  double calculateCost() {
    return 0;
  }
}

// Child class: Car
class Car extends Vehicle {
  final int numberOfSeats;
  final String fuelType;
  final int noOfDays;

  Car({
    required super.id,
    required super.brand,
    required super.model,
    required super.year,
    required super.dailyRate,
    required this.numberOfSeats,
    required this.fuelType,
    required this.noOfDays,
  });

  @override
  void getDetails() {
    super.getDetails();
    print('Number of Seats: $numberOfSeats');
    print('Fuel Type: $fuelType');
  }

  @override
  double calculateCost() {
    return dailyRate * noOfDays;
  }
}

// Child class: Truck
class Truck extends Vehicle {
  final double cargoCapacity;
  final int noOfDays;

  Truck({
    required super.id,
    required super.brand,
    required super.model,
    required super.year,
    required super.dailyRate,
    required this.cargoCapacity,
    required this.noOfDays,
  });

  @override
  void getDetails() {
    super.getDetails();
    print('Cargo Capacity: ${cargoCapacity} tons');
  }

  @override
  double calculateCost() {
    return dailyRate * noOfDays;
  }
}

// Main function
void main() {
  Vehicle car = Car(
    id: 1,
    brand: 'Toyota',
    model: 'Corolla',
    year: 2022,
    dailyRate: 3500.0,
    numberOfSeats: 5,
    fuelType: 'Petrol',
    noOfDays: 3,
  );

  print('--- Car Details ---');
  car.getDetails();
  print('Total Cost: Rs. ${car.calculateCost()}\n');

  Vehicle truck = Truck(
    id: 2,
    brand: 'Tata',
    model: 'LPT 1618',
    year: 2021,
    dailyRate: 6000.0,
    cargoCapacity: 10.5,
    noOfDays: 5,
  );

  print('--- Truck Details ---');
  truck.getDetails();
  print('Total Cost: Rs. ${truck.calculateCost()}');
}


///////////////////////////