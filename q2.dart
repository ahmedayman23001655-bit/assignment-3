void main() {
  List<int> numbers = [1, 9, 0, 5, 4, 2];
  print(getSecondSmallest(numbers));
}
int getSecondSmallest(List<int> arr) {
  int smallest = arr[0];
  int secondSmallest = arr[0];
  for (int i = 1; i < arr.length; i++) {
    if (arr[i] < smallest) {
      secondSmallest = smallest;
      smallest = arr[i];
    } else if (arr[i] != smallest &&
        (secondSmallest == smallest || arr[i] < secondSmallest)) {
      secondSmallest = arr[i];
    }
  }
  return secondSmallest;
}