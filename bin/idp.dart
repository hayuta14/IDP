import 'dart:io';

import 'package:idp/idp.dart';

void main(List<String> arguments) {
  stdout.writeln('=== TASC Employee Management ===');
  var running = true;

  while (running) {
    _printMenu();
    stdout.write('Select an option: ');
    final choice = stdin.readLineSync()?.trim() ?? '';

    switch (choice) {
      case '1':
        _handleAddEmployee();
        break;
      case '2':
        _handleGetAllEmployees();
        break;
      case '3':
        _handleUpdateEmployee();
        break;
      case '4':
        _handleShowEmployees();
        break;
      case '5':
        running = false;
        stdout.writeln('Goodbye!');
        break;
      default:
        stdout.writeln('Invalid option, please try again.');
    }
    stdout.writeln('');
  }
}

void _printMenu() {
  stdout.writeln('-------------------------------');
  stdout.writeln('1. Add new employee');
  stdout.writeln('2. Get all employees');
  stdout.writeln('3. Update employee');
  stdout.writeln('4. Show employees');
  stdout.writeln('5. Exit');
}

void _handleAddEmployee() {
  stdout.writeln('--- Add Employee ---');
  stdout.write('Id: ');
  final id = stdin.readLineSync()?.trim();
  stdout.write('Full name: ');
  final name = stdin.readLineSync()?.trim();
  stdout.write('Birthday (yyyy-mm-dd): ');
  final birthdayRaw = stdin.readLineSync()?.trim();
  stdout.write('Address: ');
  final address = stdin.readLineSync()?.trim();
  stdout.write('Phone number: ');
  final phoneNumber = stdin.readLineSync()?.trim();

  if ([
    id,
    name,
    birthdayRaw,
    address,
    phoneNumber,
  ].any((value) => value == null || value.isEmpty)) {
    stdout.writeln('All fields are required. Employee not added.');
    return;
  }

  try {
    final birthday = DateTime.parse(birthdayRaw!);
    final employee = addNewEmployee(
      Employee(
        id: id!,
        fullName: name!,
        birthday: birthday,
        address: address!,
        phoneNumber: phoneNumber!,
      ),
    );
    stdout.writeln('Employee added: ${employee.fullName}');
  } on FormatException {
    stdout.writeln('Invalid date format. Employee not added.');
  } on ArgumentError catch (error) {
    stdout.writeln('Error: ${error.message}');
  }
}

void _handleGetAllEmployees() {
  stdout.writeln('--- All Employees (raw) ---');
  final employees = getAllEmployee();
  if (employees.isEmpty) {
    stdout.writeln('No employees saved.');
    return;
  }
  for (final employee in employees) {
    stdout.writeln(employee);
  }
}

void _handleUpdateEmployee() {
  stdout.writeln('--- Update Employee ---');
  stdout.write('Employee Id to update: ');
  final id = stdin.readLineSync()?.trim();
  if (id == null || id.isEmpty) {
    stdout.writeln('Id is required.');
    return;
  }

  stdout.write('New full name (leave blank to keep current): ');
  final name = stdin.readLineSync()?.trim();
  stdout.write('New birthday (yyyy-mm-dd, blank to keep): ');
  final birthdayRaw = stdin.readLineSync()?.trim();
  stdout.write('New address (blank to keep): ');
  final address = stdin.readLineSync()?.trim();
  stdout.write('New phone number (blank to keep): ');
  final phoneNumber = stdin.readLineSync()?.trim();

  DateTime? birthday;
  if (birthdayRaw != null && birthdayRaw.isNotEmpty) {
    try {
      birthday = DateTime.parse(birthdayRaw);
    } on FormatException {
      stdout.writeln('Invalid date format. Update cancelled.');
      return;
    }
  }

  final updated = updateEmployee(
    id,
    fullName: name?.isNotEmpty == true ? name : null,
    birthday: birthday,
    address: address?.isNotEmpty == true ? address : null,
    phoneNumber: phoneNumber?.isNotEmpty == true ? phoneNumber : null,
  );

  if (updated) {
    stdout.writeln('Employee $id updated.');
  } else {
    stdout.writeln('Employee with id $id not found.');
  }
}

void _handleShowEmployees() {
  stdout.writeln('--- Employee Summary ---');
  stdout.writeln(showAllEmployee());
}
