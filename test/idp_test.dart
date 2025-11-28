import 'package:idp/idp.dart';
import 'package:test/test.dart';

void main() {
  setUp(() {
    clearEmployees();
  });

  test('add and get employees', () {
    final employee = addNewEmployee(
      Employee(
        id: 'E-1',
        fullName: 'Test User',
        birthday: DateTime(2000, 1, 1),
        address: 'Address 1',
        phoneNumber: '0123456789',
      ),
    );

    final result = getAllEmployee();
    expect(result, hasLength(1));
    expect(result.first.id, employee.id);
  });

  test('update employee fields', () {
    addNewEmployee(
      Employee(
        id: 'E-2',
        fullName: 'Old Name',
        birthday: DateTime(1999, 12, 31),
        address: 'Old Address',
        phoneNumber: '000',
      ),
    );

    final updated = updateEmployee(
      'E-2',
      fullName: 'New Name',
      address: 'New Address',
    );

    expect(updated, isTrue);
    final employee = getAllEmployee().first;
    expect(employee.fullName, 'New Name');
    expect(employee.address, 'New Address');
  });

  test('showAllEmployee formats output', () {
    expect(showAllEmployee(), contains('No employees'));

    addNewEmployee(
      Employee(
        id: 'E-3',
        fullName: 'Format Name',
        birthday: DateTime(1980, 6, 15),
        address: 'Somewhere',
        phoneNumber: '111',
      ),
    );

    final output = showAllEmployee();
    expect(output, contains('Total employees: 1'));
    expect(output, contains('Format Name'));
  });
}
