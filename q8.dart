import 'dart:io';
void main() {
  List<int> numbers = [1, 2, 3, 2, 1, 6, 3, 4, 5, 2];
  getDistinctNumbers(numbers);
}
void getDistinctNumbers(List<int> arr) {
  List<int> distinct = [];

  for (int i = 0; i < arr.length; i++) {
    bool alreadyExists = false;

    for (int j = 0; j < distinct.length; j++) {
      if (arr[i] == distinct[j]) {
        alreadyExists = true;
        break;
      }
    }
    if (!alreadyExists) {
      distinct.add(arr[i]);
    }
  }
  print("The distinct number is ${distinct.length}");
  stdout.write("The distinct ");
  for (int i = 0; i < distinct.length; i++) {
    stdout.write("${distinct[i]} ");
  }
}