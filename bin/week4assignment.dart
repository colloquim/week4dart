// bin/week4assignment.dart
import 'dart:io';
import 'package:intl/intl.dart';

// STRING MANIPULATION DEMO
void stringManipulationDemo() {
  print("\n--- STRING MANIPULATION ---");

  String firstName = "Collins";
  String lastName = "Kibet";

  // Concatenation
  String fullName = firstName + " " + lastName;
  print("Concatenation: $fullName");

  // Interpolation
  String intro = "My name is $firstName $lastName.";
  print("Interpolation: $intro");

  // Substring
  print(
    "Substring (first 4 letters of last name): ${lastName.substring(0, 4)}",
  );

  // Case conversion
  print("Uppercase: ${fullName.toUpperCase()}");
  print("Lowercase: ${fullName.toLowerCase()}");

  // Reverse string
  String reversed = fullName.split('').reversed.join('');
  print("Reversed: $reversed");

  // Count length
  print("Length: ${fullName.length}");
}

//  COLLECTIONS DEMO
void collectionsDemo() {
  print("\n--- COLLECTIONS DEMO ---");

  // List
  List<String> fruits = ["Apple", "Banana", "Mango"];
  fruits.add("Orange");
  fruits.remove("Banana");
  print("List (Fruits): $fruits");

  // Set
  Set<int> uniqueNumbers = {1, 2, 2, 3, 4};
  uniqueNumbers.add(5);
  print("Set (Unique Numbers): $uniqueNumbers");

  // Map
  Map<String, dynamic> person = {
    "name": "Collins",
    "age": 24,
    "city": "Nairobi",
  };
  person["age"] = 25; // Update value
  print("Map (Person Info): $person");

  // Iterating over list
  print("Iterating List:");
  for (var fruit in fruits) {
    print(" - $fruit");
  }
}

//  FILE HANDLING DEMO
Future<void> fileHandlingDemo() async {
  print("\n--- FILE HANDLING DEMO ---");

  final inputFile = File('input.txt');
  final outputFile = File('output.txt');

  try {
    // Write data to input file
    await inputFile.writeAsString(
      "This is a sample input file.\nWelcome to Dart!",
    );
    print("Wrote to input.txt");

    // Read data from file
    String content = await inputFile.readAsString();
    print("Read from file:\n$content");

    // Write processed data to new file
    await outputFile.writeAsString(content.toUpperCase());
    print("Created output.txt with uppercase content.");
  } catch (e) {
    print("Error during file handling: $e");
  }
}

//  DATE AND TIME DEMO
void dateAndTimeDemo() {
  print("\n--- DATE AND TIME DEMO ---");

  DateTime now = DateTime.now();
  print("Current Date and Time: $now");

  // Formatting
  String formatted = DateFormat('yyyy-MM-dd – kk:mm').format(now);
  print("Formatted: $formatted");

  // Add/Subtract days
  DateTime nextWeek = now.add(Duration(days: 7));
  DateTime lastWeek = now.subtract(Duration(days: 7));
  print("Next week: $nextWeek");
  print("Last week: $lastWeek");

  // Difference between two dates
  Duration diff = nextWeek.difference(lastWeek);
  print("Difference between next and last week: ${diff.inDays} days");
}

// COMBINED EXERCISE
Future<void> combinedApp() async {
  print("\n=== COMBINED APPLICATION ===");
  print("Enter text (type 'exit' to quit):\n");

  List<Map<String, String>> entries = [];

  while (true) {
    stdout.write("Your input: ");
    String? input = stdin.readLineSync();

    if (input == null) break;
    if (input.trim().toLowerCase() == 'exit') {
      print("Exiting...");
      break;
    }

    String uppercase = input.toUpperCase();
    String reversed = input.split('').reversed.join('');
    String length = input.length.toString();
    String timestamp = DateFormat('y-MM-dd – HH:mm:ss').format(DateTime.now());

    print("Uppercase: $uppercase | Reversed: $reversed | Length: $length");

    entries.add({
      "original": input,
      "uppercase": uppercase,
      "reversed": reversed,
      "length": length,
      "timestamp": timestamp,
    });
  }

  final file = File('combined_results.txt');
  try {
    await file.writeAsString(
      entries
          .map(
            (e) =>
                "${e['timestamp']} | ${e['original']} | ${e['uppercase']} | ${e['reversed']} | Length: ${e['length']}",
          )
          .join('\n'),
    );
    print("\nSaved all results to combined_results.txt");
  } catch (e) {
    print("Error writing file: $e");
  }

  print("\n--- Summary ---");
  for (var entry in entries) {
    print("- ${entry['uppercase']} (${entry['timestamp']})");
  }

  print("\nDone!");
}

Future<void> main() async {
  stringManipulationDemo();
  collectionsDemo();
  await fileHandlingDemo();
  dateAndTimeDemo();
  await combinedApp();
}
