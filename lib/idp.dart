/// Represents one TASC employee record.
class Employee {
  Employee({
    required this.id,
    required this.fullName,
    required this.birthday,
    required this.address,
    required this.phoneNumber,
  });

  final String id;
  String fullName;
  DateTime birthday;
  String address;
  String phoneNumber;

  @override
  String toString() =>
      'Employee(id: $id, fullName: $fullName, birthday: ${birthday.toIso8601String()}, address: $address, phone: $phoneNumber)';
}

/// In-memory store. Replace with real DB later if needed.
final List<Employee> _employees = [];

/// Clears in-memory employees (useful for tests).
void clearEmployees() => _employees.clear();

/// Adds a new employee to the in-memory store.
Employee addNewEmployee(Employee employee) {
  final alreadyExists =
      _employees.any((existing) => existing.id == employee.id);
  if (alreadyExists) {
    throw ArgumentError.value(
      employee.id,
      'employee.id',
      'Employee with this id already exists',
    );
  }
  _employees.add(employee);
  return employee;
}

/// Returns an immutable view of all employees.
List<Employee> getAllEmployee() => List.unmodifiable(_employees);

/// Updates an employee by id. Returns true if updated, false otherwise.
bool updateEmployee(
  String id, {
  String? fullName,
  DateTime? birthday,
  String? address,
  String? phoneNumber,
}) {
  for (final employee in _employees) {
    if (employee.id == id) {
      if (fullName != null) employee.fullName = fullName;
      if (birthday != null) employee.birthday = birthday;
      if (address != null) employee.address = address;
      if (phoneNumber != null) employee.phoneNumber = phoneNumber;
      return true;
    }
  }
  return false;
}

/// Returns a formatted string of all employees (or a placeholder if none).
String showAllEmployee() {
  if (_employees.isEmpty) {
    return 'No employees available.';
  }
  final buffer = StringBuffer('Total employees: ${_employees.length}\n');
  for (final employee in _employees) {
    buffer.writeln(' - ${employee.fullName} (${employee.id})');
    buffer.writeln('   Birthday: ${employee.birthday.toLocal()}');
    buffer.writeln('   Address: ${employee.address}');
    buffer.writeln('   Phone: ${employee.phoneNumber}');
  }
  return buffer.toString().trimRight();
}
