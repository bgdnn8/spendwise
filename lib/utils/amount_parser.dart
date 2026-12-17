/// SW-24: parses money amounts typed by the user.
///
/// Accepts both "12.50" and "12,50" (Ukrainian decimal comma) and
/// ignores spaces used as thousand separators ("1 250,00").
double? parseAmount(String input) {
  final normalized = input.replaceAll(' ', '').replaceAll(',', '.');
  final value = double.tryParse(normalized);
  if (value == null || value <= 0) return null;
  return value;
}
