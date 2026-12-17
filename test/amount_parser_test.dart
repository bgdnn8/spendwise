import 'package:flutter_test/flutter_test.dart';
import 'package:spendwise/utils/amount_parser.dart';

void main() {
  test('comma is a decimal separator (bug SW-24)', () {
    expect(parseAmount('12,50'), 12.5);
  });

  test('dot is a decimal separator', () {
    expect(parseAmount('12.50'), 12.5);
  });

  test('spaces as thousand separators are ignored', () {
    expect(parseAmount('1 250,00'), 1250.0);
  });

  test('zero, negative and garbage are rejected', () {
    expect(parseAmount('0'), isNull);
    expect(parseAmount('-5'), isNull);
    expect(parseAmount('abc'), isNull);
  });
}
