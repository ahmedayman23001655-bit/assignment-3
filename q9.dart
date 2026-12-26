void main() {
  List<int> numbers = [1, 2, 3, 1, 3, 6];
  CountGeneral(numbers);
}
void CountGeneral(List<int> arr) {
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
  for (int i = 0; i < distinct.length; i++) {
    int count = 0;
    for (int j = 0; j < arr.length; j++) {
      if (distinct[i] == arr[j]) {
        count++;
      }
    }
    print("${distinct[i]}  >$count");
  }
}