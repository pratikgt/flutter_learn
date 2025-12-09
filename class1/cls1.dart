import 'dart:math';

void main() {
  List<int> arr = [];
  var random = Random();
  for (int i = 0; i < 10; i++) {
    arr.add(i);
    int randomInt = random.nextInt(100);
    print('Random integer: $randomInt');
  }
  sumofarray(arr);
}

int sumofarray(List<int> arr) {
  int sum = 0;
  for (int i = 0; i < 10; i++) {
    sum += arr[i];
  }
  return sum;
}
