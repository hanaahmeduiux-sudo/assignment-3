import 'dart:io';

void selectionSort(List<int> numbers) {
  for (int i = 0; i < numbers.length - 1; i++) {
    int minIndex = i;

    for (int j = i + 1; j < numbers.length; j++) {
      if (numbers[j] < numbers[minIndex]) {
        minIndex = j;
      }
    }

    int temp = numbers[i];
    numbers[i] = numbers[minIndex];
    numbers[minIndex] = temp;
  }
}

void main() {
  String text = stdin.readLineSync()!;

  List<String> parts = text.split(" ");
  List<int> numbers = [];

  for (int i = 0; i < parts.length; i++) {
    numbers.add(int.parse(parts[i]));
  }

  selectionSort(numbers);
  print(numbers);
}