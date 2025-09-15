//  Q7
//  Ask the user to input a list of integers.
//- Print the largest number, the smallest number, and their difference.
//- Calculate the average of the list.
//- Print all numbers that are above the average.
//- Finally, print how many numbers are even and how many are odd in the list.

import 'dart:io';

void main() {
  print('Enter a list of integers separated by spaces:');
  
  int largest = 0;
  int smallest = 0;
  int difference = 0;
  int evenCount = 0;
  int oddCount = 0;
  double average = 0.0;
  int sum = 0;
  List<int> aboveAverage = [];
  
  String? input = stdin.readLineSync();
  
  if (input != null && input.isNotEmpty) {
    List<String> stringList = input.split(' ');
    List<int> numbers = [];
    
    // Parse all numbers first
    for (int i = 0; i < stringList.length; i++) {
      int number = int.parse(stringList[i]);
      numbers.add(number);
      sum += number;
    }
    
    // Calculate average
    average = sum / numbers.length;
    
    // Initialize largest and smallest with first number
    largest = numbers[0];
    smallest = numbers[0];
    
    // Find largest, smallest, count even/odd, and numbers above average
    for (int number in numbers) {
      // Find largest and smallest
      if (number > largest) {
        largest = number;
      }
      if (number < smallest) {
        smallest = number;
      }
      
      // Count even and odd
      if ((number % 2) == 0) {
        evenCount++;
      } else {
        oddCount++;
      }
      
      // Check if above average
      if (number > average) {
        aboveAverage.add(number);
      }
    }
    
    // Calculate difference
    difference = largest - smallest;
    
    // Print results
    print('Largest number: $largest');
    print('Smallest number: $smallest');
    print('Difference: $difference');
    print('Average: ${average.toStringAsFixed(2)}');
    print('Numbers above average: $aboveAverage');
    print('Even numbers count: $evenCount');
    print('Odd numbers count: $oddCount');
  } else {
    print('No input provided.');
  }
}