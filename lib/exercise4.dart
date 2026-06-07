// Exercise 4 - Stream Transformation
// Goal: Use map() and where() with streams.

Future<void> exercise4() async {
  print("===== Exercise 4: Stream Transformation =====");

  Stream<int> numbers = Stream.fromIterable([1, 2, 3, 4, 5]);
  Stream<int> squaredNumbers = numbers.map((number) {
    return number * number;
  });
  Stream<int> evenSquares = squaredNumbers.where((number) {
    return number % 2 == 0;
  });


  await for (int value in evenSquares) {
    print("Even square: $value");
  }

  print("");
}