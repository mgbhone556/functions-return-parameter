import 'dart:io';

// 1. Function definition
// double: the return type (it gives back a decimal number)
// (double a, double b, String op): these are the parameters
double calculate(double a, double b, String op) {
  switch (op) {
    case '+':
      return a + b; // 'return' sends the value back and EXITS the function
    case '-':
      return a - b;
    case '*':
      return a * b;
    case '/':
      if (b == 0) {
        print("❌ Error: Cannot divide by zero!");
        return 0; 
      }
      return a / b;
    default:
      print("❌ Invalid Operation");
      return 0;
  }
}

void main() {
  print("--- Simple Dart Calculator ---");

  // Input First Number
  stdout.write("Enter first number: ");
  double num1 = double.parse(stdin.readLineSync() ?? "0");

  // Input Operation
  stdout.write("Enter operation (+, -, *, /): ");
  String? oper = stdin.readLineSync();

  // Input Second Number
  stdout.write("Enter second number: ");
  double num2 = double.parse(stdin.readLineSync() ?? "0");

  // 2. Function Call
  // we pass our variables into the parameters (num1, num2, oper)
  double result = calculate(num1, num2, oper ?? "+");

  print("----------------------------");
  print("📊 Result: $num1 $oper $num2 = $result");
}