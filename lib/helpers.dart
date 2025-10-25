// Helpers.dart
Map<String, String> processString(String input) {
  String uppercase = input.toUpperCase();
  String reversed = input.split('').reversed.join('');
  String length = input.length.toString();

  return {
    'uppercase': uppercase,
    'reversed': reversed,
    'length': length,
    'display': 'Uppercase: $uppercase | Reversed: $reversed | Length: $length',
  };
}
