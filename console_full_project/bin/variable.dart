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
  //! Dart is an Object Oriented Programming Language -> Mostly Everthing in Dart is a class, and Objects are instance of these classes.
  //! Everthing you place inside a Dart's variable is an Object => an instance of a class
  int z = 5; // == int z = int(value:5);
  //! Dart is a Strongly Typed language meaning that everthing has a type.
  //! Explicit Type Annotations are optional; Dart is able to infer types
  // var keyword @compile-time, dynamic keyword @run-time
  //! Dart is a Sound typed System, it cant never evaluate into an unknown state.
  //! Variables can't contain null, unless you say they can //--> int a; <---Non-nullable int? a; <--- Nullable.
  //! Dart is an Ecosystem based on Packages
  //! Dart Packages can depend one on another
  //! Dart Packages use libraries to share code one with another
  //! Libraries are stored inside the lib folder
  //! Files outside lib folder are not shared with other packages.

  // print('Hello world: ${console_full_project.calculate()}!');
  print(Z('SANJEEVI'));
  print(Y(nonNullable: 'NonNullable'));
  String car = "BMW";
  // String -> the type of the variable
  // car -> the variable name (identifier)
  // 'BMW' -> the value of the variable

  // if values are not been assigned it does take has an null value

  // so.. Non-Nullable Variables Must be initialized (To a NON-NULL VALUE) Before Accessed or Used (Not neccesarily at declaration!)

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

  var vi = 5;
  print(vi);
  vi = 6;
  print(vi);

  dynamic di = [3, 4, 5];

  // di.add('zdc');

  // print(di);
  final int first;
  first = 4;

  const last = 4;
  // last =6;

  //! dynamic / var / final / const

  // dynamic -> Less Restrictive
  // const -> Most Restrictive.

  // dynamic -> can change variable type, variable can be Reassigned to another value (The same type or Not)
  // var -> can't change varible type, variable can be Reassigned to another value (The Same Type).
  // final -> can't change variable type, variables can't be Reassigned to another value.
  // Const -> can't change Variable type, Variables can't be Reassigned to another value.

  // Then Difference between
  // Final & Const?

  // Const -> cant only creates an variable it also been used on values and Constructors that create an constant values.

  // Marking Varibale as Const
  // const pi = 3.1415

  // Marking value as Const see the definition
  // int a = 5 ; // int a = const int(value:5);

  // a is not const, so it can be reassigned
  // a = 6;
  // a = 7;
  // a = 8;

  // var list = const [1,2,3];

  //! if the value is const [1,2,3], it does not mean variable of the value is constant .
  //var list 2 = const [1,2,3];

  // if variable been marked as const -> whole is const and can't reassign to the another values.

  // const list3 = [2,2,2];

  //! final list3 DOES NOT Mean [1,2,3] list is const!
  final list3 = [1, 2, 3];

  //! since [1,2,3] is not const, you can mutate its content

  list3.add(4);
  list3.add(5);
  list3.add(6);

  //! here list6 been assigned on the const values
  // final list6 = const [1, 2, 3];
  // but by modifing the list6 does give an error as it is only have an references but on compile time it throws an run time error.

  // list6.add(4);
  // list6.add(5);
  // list6.add(6);

  //! yet list3 is an final variable it can't be reassigned.

  // list3 = [1,2,3];

  //! but list3 can be modified as mentions above.

  final list4 = const [1, 2, 3];
  const list5 = [1, 2, 3];

  print(list4.hashCode);
  print(list5.hashCode);

  // var c1 = C(list: [1, 2, 3]);
  // var c2 = C(list: [1, 2, 3]);

  // print(c1.hashCode);
  // print(c2.hashCode);

  //! Both HashCodes are not same --> so, ->> so, even if the values are same and from the same class,
  //! --> it should be like the -> constructor of C should marked as the const -> so on that case hascode will be same.

  var c1 = const C(list: [1, 2, 3]);
  var c2 = const C(list: [1, 2, 3]);

  print('Class C ${c1.hashCode}');
  print('Class C ${c2.hashCode}');

  var iden = Identical('SANJEEVI');
  var iden1 = Identical('SANJEEvI');

  print(
    'Identical without HashCode Override but with == override ${iden == iden1}',
  );
  print('Identical with HashCode & with == override ${iden == iden1}');
}

// if need to use the const value on the instance class it should marked as an static
class B {
  static const b = 5;
}

class C {
  //! final list that will hold constant lists.
  final List<int>? list;
  const C({this.list});
}

class Z {
  Z(this.name) : age = '27';
  final String name;
  final String age;

  @override
  String toString() {
    return '$name, $age';
  }
}

class Y {
  Y({required this.nonNullable, this.nullable})
    : afterConstructorInitialization = 'act',
      lateInitialization = 'LatelyInitialized',
      lateNullable = 'LateNullable';

  final String nonNullable;
  final String? nullable;
  late String lateNullable;
  late String lateInitialization;
  late String? withoutTheConstructor;
  final String afterConstructorInitialization;

  @override
  String toString() {
    return '$nonNullable, $nullable, $afterConstructorInitialization, $lateInitialization, $lateNullable';
    //!here the withoutheconstructor should be declared before accessing it.
    // $withoutTheConstructor ';
  }
}

class Identical {
  Identical(this.name);
  // final Object name1;
  final String name;

  @override
  bool operator ==(Object other) =>
      other is Identical && other.name == name ? true : false;

  @override
  int get hashCode => name.hashCode;
}

class Fish {}


//! What is canonicalized? -> 
//! diff between identical vs == in dart.
//! Identical Class are been like the one which has been the go-to resource for an identification and for the Identical Class have an == operator so, the wihout canonical it will be true, actually.
// and even without the hashCode it can be like the false statement, why hashcode is important. ()