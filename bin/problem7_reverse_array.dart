import 'dart:io';

void reverseArray(List<int> arr) {
  for (int i = arr.length - 1; i >= 0; i--) {
    stdout.write('${arr[i]} ');
  }
  print('');
}

void main() {
  List<int> arr = stdin.readLineSync()!.split(' ').map(int.parse).toList();
  reverseArray(arr);
}