void main() {
  //* Usecase 1 :
  // A().toString();
  //* Usecase 2 :
  /* var init = A();
  // print(init.a);
  // print(init.b);
  // print(init.c);
  // init.d = 4;
  // print(init.d);
  print("a: ${init.a}");
  print("b: ${init.b}");
  print("c: ${init.c}");
  print("d: ${init.d}");

  init.e = 5;
  print("e: ${init.e}");

  init.f = null;
  print("f: ${init.f}");

  init.g = 20;
  print("g: ${init.g}");

  init.h = null;
  print("h: ${init.h}");
  A.i = 6;
  print("i: ${A.i}");
  A.j = 4;
  print("j: ${A.j}");
  // A. = 5;
  print("k: ${A.k}");
  print("l: ${A.l}");

  A.m = 500;
  print("m: ${A.m}");

  A.n = null;
  print("n: ${A.n}");

  A.o = 99;
  print("o: ${A.o}");
*/

  //* usecase 3:

  // print(Point(5, 6).toString());

  print(Point2.zerox());
  print(Point3.origin(1));
  print(Point4);

  // Solution().fizzBuzz(3);
}

//* usecase 1 : Any Class been created by default it will extend the Object class (Object class is an -> Top Level for every Data Type in the Dart).
// class A {
//   @override
//   String toString() {
//     final String = super.toString();
//     return '$String';
//   }
// }

//* usecase 2 : Instantiate an Instance Varable of the class, how and even its need to initialized used for better usablity.
//! #Rule 1 -> Any Fields that been Created inside the class will have an Default Getters Method.
//! Rule 2 -> Any Non-final field & final late Fields will have a Default Setter Method.

// class A {
//   int a = 10;
//   int? b;
//   final int c = 3;
//   final int? d = 4;
//   late int e;
//   late int? f;
//   late final int g;
//   late final int? h;
//? Static variables must be initialized unless marked late
//   static int i = 5;
//   static int? j;
//   static final int k = 4;
//   static final int? l = 6;
//   static late final int m;
//   static late final int? n;
//   static late int o;
//   static late int? p;

//   // late final int c = 9;

//   // late int d;

//   // static late final int e;
//   // static int f = 8;
//   // static late g;
//   // static final int h;
// }

//* Usecase 3 -> Class Constructors.

//! keyword - this vs without this.

// class Point {
//   int? x;
//   int? y;

//   //* This is an Constructor (Method) for which the class been called.
//   Point(int x, int y) : x = 4, y = 6
//   //* this is an Initializer in which the actual fields been initialized aswell.
//   {
//     //-> this keywork refers the this class variables, if not (this removed it will refer and print the 4,6)
//     this.x = x;
//     this.y = y;
//   }

//   @override
//   String toString() {
//     return '$x,$y';
//   }
// }

//! with this keyword.(Generative Constructor)

class Point {
  final int x;
  final int y;
  Point(this.x, this.y);
}

//! required Parameters.

class Point1 {
  final int x;
  final int y;
  Point1({required this.x, required this.y});
}

//! Named Constructor
const xOrigin = 0;
const yOrigin = 0;

class Point2 {
  final int x;
  final int y;

  Point2(this.x, this.y);

  Point2.zerox() : x = xOrigin, y = yOrigin;

  @override
  String toString() {
    return '$x, $y';
  }
}

//! redirecting Constructor

class Point3 {
  final int x;
  final int y;

  Point3(this.x, this.y);

  Point3.origin(int x) : this(x, 0);

  @override
  String toString() {
    return 'Point 3 -> Redirecting Constructor : $x $y';
  }
}

//! constant Constructor

class Point4 {
  static const immutableConstructor = Point4(0, 0);
  final int x;
  final int y;

  const Point4(this.x, this.y);

  @override
  String toString() {
    return 'Const $x, $y';
  }
}

//!
