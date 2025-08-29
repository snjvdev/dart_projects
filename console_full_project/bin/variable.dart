import 'package:console_full_project/console_full_project.dart'
    as console_full_project;

//! Global Variable...
String global = 'Global Variable';

class A {
  //Static Variable
  static int totalStrengthOfAnClassRoom = 0;

  // Static Nullable could print the value if its null.
  static int? staticNullable;

  // here before using this static variable it should be declared.. nor it throws an error..
  static late int? lateStaticNullable;

  //Instance Variable
  int? studentId;

  late int nonnullableInstance;

  int? nullableInstance = 20;

  // if nonNullable need to be declared --> its need to be declared before the constructor runs.. or it should be declared while initialization.
  int nonnullableInstance2;

  A({this.studentId}) : nonnullableInstance2 = 20 {
    nonnullableInstance = 10;
  }

  // A() -> Parameter list.
  // {this.studentId} --> Named Parameter

  // A({this.studentId}) -> this can also written as the -->

  //! Instead of Writing this..
  // A({int? studentId}) {
  //     this.studentId = studentId;
  //   }

  //! shorten like this -->
  // A({this.studentId})

  @override
  String toString() {
    return "A('$studentId', '$nonnullableInstance', '$nullableInstance')";
  }
}

// where late is been helpful.. go on to the print method..
class WeatherTemperature {
  late int temperature = readTemperature();

  readTemperature() => 10;
}

void main(List<String> arguments) {
  // print('Hello world: ${console_full_project.calculate()}!');

  //! Global Variable...
  print(global);

  //! Static Variable...
  print(A.totalStrengthOfAnClassRoom);

  print(A.staticNullable);

  final a = A.lateStaticNullable = 4;
  print(a);
  // print(A.lateStaticNullable);
  // | this will throws an error

  // Declaring the Instance Variable....
  final b = A(studentId: 2);

  print(A.lateStaticNullable);

  print(b);

  print(A().toString());

  final alfa = A(studentId: 2)..nonnullableInstance = 9;

  print(alfa.nonnullableInstance);

  print(alfa.nullableInstance);

  //! where late is useful...
  // late temperature var in WeatherTemperature is not declared here..
  print(WeatherTemperature());

  // but we tring to access it, this could be declared and accessed for first time, which means late declarazation..
  print(WeatherTemperature().temperature);
}
