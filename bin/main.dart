import 'dart:io';

import '../lib/student.dart';

void main() {
  List<Student> students = [];

  while (true) {
    print("======================");
    print("1. Add a Student");
    print("2. List Students");
    print("3. Exit");

    stdout.write("Choose an Option");
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write("Enter Student Names");
        String name = stdin.readLineSync() ?? '';
        stdout.write("Enter Student's Age");
        int age = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

        var student = Student(name, age);
        students.add(student);
        print("Student Added Successfully");
        break;

      case '2':
        if (students.isEmpty) {
          print("No students yet.");
        } else {
          print("\n--- Students List ---");
          for (var s in students) {
            s.greet();
          }
        }
        break;

      case '3':
        print("Exiting...");
        return;

      default:
        print("Invalid choice. Try again.");
    }
  }
}
