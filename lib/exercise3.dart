// Exercise 3 - Async + Microtask Debugging
// Goal: Differentiate microtask and event queues.

import 'dart:async';

void exercise3() {
  print("===== Exercise 3: Async + Microtask Debugging =====");
  print("1. Start");

  scheduleMicrotask(() {
    print("3. Microtask");
  });


  Future(() {
    print("4. Future event");
  });

  print("2. End");

  print("Expected order: Start -> End -> Microtask -> Future event");
  print("");
}