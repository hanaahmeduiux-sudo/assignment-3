/*int getSecondSmallest(List<int> arr) {
  int smallest = arr[0];
  int second = 99999;

  for (int i = 1; i < arr.length; i++) {
    if (arr[i] < smallest) {
      second = smallest;
      smallest = arr[i];
    } else if (arr[i] > smallest && arr[i] < second) {
      second = arr[i];
    }
  }
  return second;
}

void main() {
  print(getSecondSmallest([1, 9, 0, 5, 4, 2]));  // 1
}*/

import 'dart:io';

int getSecondSmallest(List<int> arr) {
int smallest = 999999999;
int second = 999999999;
for (int i = 0; i < arr.length; i++) {
if (arr[i] < smallest) {
second = smallest;
smallest = arr[i];
} else if (arr[i] < second && arr[i] != smallest) {
second = arr[i];
}
}
return second;
}

void main() {
List<int> arr = stdin.readLineSync()!.split(' ').map(int.parse).toList();
print(getSecondSmallest(arr));
}