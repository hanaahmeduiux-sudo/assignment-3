import 'dart:io';

void countGeneral(List<int> numbers) {
  for (int i = 0; i < numbers.length; i++) {
    bool seenBefore = false;

    for (int j = 0; j < i; j++) {
      if (numbers[j] == numbers[i]) {
        seenBefore = true;
      }
    }

    if (seenBefore == false) {
      int count = 0;

      for (int k = 0; k < numbers.length; k++) {
        if (numbers[k] == numbers[i]) {
          count++;
        }
      }

      print("${numbers[i]}->$count");
    }
  }
}

void main() {
  String text = stdin.readLineSync()!;

  List<String> parts = text.split(" ");
  List<int> numbers = [];

  for (int i = 0; i < parts.length; i++) {
    numbers.add(int.parse(parts[i]));
  }

  countGeneral(numbers);
}