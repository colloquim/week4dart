// bin/week4assignment.dart
import 'dart:io';
import 'package:intl/intl.dart';
import '../lib/helpers.dart';

void main() async {
  print(" Week 4 Assignment ");
  print("Enter text (type 'exit' to quit):\n");

  List<Map<String, String>> entries = [];

  while (true) {
    stdout.write("Your input: ");
    String? input = stdin.readLineSync();

    if (input == null) break;

    // Exit condition
    if (input.trim().toLowerCase() == 'exit') {
      print("Exiting program...");
      break;
    }

    // Use helper function
    var result = processString(input);

    print(result['display']);

    // Add date/time
    String timestamp = DateFormat('y-MM-dd – HH:mm:ss').format(DateTime.now());

    // Store results
    entries.add({
      "original": input,
      "uppercase": result['uppercase']!,
      "reversed": result['reversed']!,
      "length": result['length']!,
      "timestamp": timestamp,
    });
  }

  // Save data to files
  final inputFile = File('user_inputs.txt');
  final outputFile = File('processed_results.txt');

  try {
    await inputFile.writeAsString(entries.map((e) => e['original']).join('\n'));
    await outputFile.writeAsString(
      entries
          .map(
            (e) =>
                "${e['timestamp']} | ${e['original']} | ${e['uppercase']} | ${e['reversed']} | Length: ${e['length']}",
          )
          .join('\n'),
    );

    print("\nFiles saved successfully!");
  } catch (e) {
    print("Error while saving files: $e");
  }

  // Summary
  print("\n--- Summary ---");
  for (var entry in entries) {
    print("- ${entry['uppercase']} (${entry['timestamp']})");
  }

  print("\nDone!");
}
