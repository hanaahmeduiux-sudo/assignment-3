/*int getMin(List<int> arr) {
  int min = arr[0];
  for (int i = 1; i < arr.length; i++) {
    if (arr[i] < min) {
      min = arr[i];
    }
  }
  return min;
}

void main() {
  print(getMin([7, 3, 9, 2]));
}*/

import 'dart:io';

int getMin(List<int> arr) {
int min = arr[0];
for (int i = 1; i < arr.length; i++) {
if (arr[i] < min) {
min = arr[i];
}
}
return min;
}

void main() {
List<int> arr = stdin.readLineSync()!.split(' ').map(int.parse).toList();
print(getMin(arr));
}
