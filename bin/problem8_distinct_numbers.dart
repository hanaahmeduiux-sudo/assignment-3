import 'dart:io';

void getDistinctNumbers(List<int> numbers) {
  List<int> distinct = [];

  for (int i = 0; i < numbers.length; i++) {
    bool found = false;

    for (int j = 0; j < distinct.length; j++) {
      if (distinct[j] == numbers[i]) {
        found = true;
      }
    }

    if (found == false) {
      distinct.add(numbers[i]);
    }
  }

  print("The number of distinct number is ${distinct.length}");

  String line = "The distinct numbers are:";
  for (int i = 0; i < distinct.length; i++) {
    line = line + " " + distinct[i].toString();
  }
  print(line);
}

void main() {
  String text = stdin.readLineSync()!;

  List<String> parts = text.split(" ");
  List<int> numbers = [];

  for (int i = 0; i < parts.length; i++) {
    numbers.add(int.parse(parts[i]));
  }

  getDistinctNumbers(numbers);
}