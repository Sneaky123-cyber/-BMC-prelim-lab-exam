import 'dart:io';

double computeAverage(List<double> scores) {
  double total = 0;

  for (double score in scores) {
    total += score;
  }

  return total / scores.length;
}

void main() {

  stdout.write("Enter student name: ");
  String name = stdin.readLineSync() ?? "";


  int? age;

  while (age == null) {
    stdout.write("Enter age: ");
    age = int.tryParse(stdin.readLineSync() ?? "");

    if (age == null) {
      print("Invalid input. Please enter a number.");
    }
  }


  List<double> scores = [];


  for (int i = 1; i <= 3; i++) {
    double? score;

    while (score == null) {
      stdout.write("Enter quiz $i: ");
      score = double.tryParse(stdin.readLineSync() ?? "");

      if (score == null) {
        print("Invalid input. Please enter a number.");
      }
    }

    scores.add(score);
  }

  double average = computeAverage(scores);


  String status;
  String remark;

  if (average >= 75) {
    status = "Passed";
    remark = "Good job, keep it up!";
  } else {
    status = "Failed";
    remark = "Keep practicing and do your best!";
  }

  print("\n--- Student Performance Result ---");
  print("Name: $name");
  print("Age: $age");
  print("Average: ${average.toStringAsFixed(0)}");
  print("Status: $status");
  print("Remark: $remark");
}