import 'exercise1.dart';
import 'exercise2.dart';
import 'exercise3.dart';
import 'exercise4.dart';
import 'exercise5.dart';


Future<void> main() async {
  await exercise1();
  await exercise2();
  exercise3();

  await Future.delayed(Duration(milliseconds: 100));

  await exercise4();

  exercise5();

}