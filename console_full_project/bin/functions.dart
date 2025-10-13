//? Dart Functions

//* Dart is an OBJECT ORIENTED PROGRAMMING (OOP) Language
//* Mostly everything in Dart is a class , and Objects are instance of these classes.class
//* Everything you place inside a Dart's Variable is an Object => an instance of a class

//* Dart -> True Object Oriented Programming Language

// Dart Functions

// f(x) are Objects!
//class Function() -> Class that been instantiated.

void main(List<String> arguments) {
  Function f;

  // Think Functions as an Instance of an Object and can be evaluated as an int a ; -> same like these functions can be treated.

  // Assigning Function to an Variable.

  // Function functionObject;

  //* Simple Function ||
  // int first(int a ){
  //   return a;
  // }

  // here this function assigned to an function which return an variable not an function.

  //! Function functionObject = first();
  //! int first(int a ){
  //!   return a;
  //! }

  //?Problem...
  //* first is declared as int first(int a), so it’s a function that expects one int argument and returns an int.
  //* But in Function functionObject = first();, you are calling first() with no arguments. ❌ That won’t compile.

  // But we want the function variable should be assigned to an variable.

  //* Correct ways to assign a function to a variable
  //*   1. Assign the function itself (without calling it)

  //   if you want to store the function in a variable:variable

  //   int first(int a) {
  //   return a;
  // }

  // void main() {
  //   int Function(int) functionObject = first; // type-safe way
  //   print(functionObject(42)); // prints 42
  // }

  //* Here int Function(int) means: “a function that takes an int and returns an int”.

  //* If you just write Function, it works too, but it’s less safe because it accepts any function.

  //! Passing functions as function arguments to other Functions

  // int first(int a){
  //   return 5;
  //  }
  //  var functionObject = first;//! If these Variable Object been moved top of the funciton it will be throwing an Error.
  
  // void second(int Function(int) f, int a) {
  //   //! here this functions are Objects, and every function objects has a .call() method.
  //   //* f is a parameter of type int Function(int) → a function that takes an int and returns an int.
  //   //* f.call(4) explicitly calls the .call() method of the function object.
  //   //* f(5) is just syntactic sugar for the same thing.
  //   print(f.call(a));
  //   print(f(5));

  //   //! f(4)  <==>  f.call(4) Both are same but ->
  //   //* .call() makes it clear you’re calling a function object (can be useful in reflection, higher-order functions, or when the variable type is just Function).
  //   //* f(…) is the usual, concise way.
  // }

  // int first(int a) {
  //   return a;
  // }

  // var functionObject = first;
  // //* Here its an Function Calling an Another Function and Executing it... like --> second()
  // second(functionObject, 6);

  // int first1(int a) => a.isOdd ? 1 : 0;
  // --> this is an Arrow Function in which it could be useful for the calling an single expression.

  //! Anonymous Funcitons (lamdas, closures)

  //! Anonymous Function.

  //void main() {
  // Anonymous function assigned to a variable
  //   var square = (int x) {
  //     return x * x;
  //   };

  //   print(square(4)); // 16
  // }

  var list = ['Apple', 'Banana', 'Orange'].map((e) => e.toUpperCase()).toList();

  //* Here the map is like an -> anonymous function which will be takes the function of inputs and turns it into the desired expression.
  // if we dont need to use anonymous functions, instead how should we be using it.

  String toUpperCase(String value) {
    return value.toUpperCase();
  }

  var list1 = ['Apple', 'Banana', 'Orange'].map(toUpperCase);
  print(list1);

  //! has this is difficult to do so.., we could be use closure to been used.
  var list2 = ['Apple', 'Banana', 'Orange'].map((String e) {
    e.toUpperCase();
  }).toList();

  // |-> Here is the anonymous function -> (String e) {
  //   e.toUpperCase();
  // } that is been used on the map...

  //! and if it need to be used on the single expression, could be used the arrow Function.

  var list3 = [
    'Apple',
    'Banana',
    'Orange',
  ].map((String e) => e.toUpperCase()).toList();

  //! its Same as anonymous function above, but shorter.
  //!  lambda is just shorthand for a function with one expression.
  //! Uses the => syntax.

  int first(a) => a + 1;

  //! Closures.

  void second(int Function(int) f, int a) {
    print(f.call(a));
    print(f(5));
  }

  second(first, 5);

  //! f(x) parameters

  //* 1. Required Positional Parameters
  //* 2. Optional Positional parameters
  //* 3. Required Named Parameters
  //* 4. Optional Named Parameters.

  void requiredPositionalParameters(int a, int b) => print('$a $b');
  void optionalPositionalParameters([int a = 10, int b = 20]) => print('$a $b');
  void requiredNamedParameters({required int a, required int b}) =>
      print('$a $b');
  void optionalNamedParameters({int a = 10, int b = 20}) => print('$a $b');
  void mix(int a, {required int b}) => print('$a $b');

  //! Lexical Scope...

  int topLevel = 9;

  void a() {
    print(topLevel);
    //! here the avar is not been declared are top level funaction is not declared so, its cant be accessible.
    // print(aVar);
    void b() {
      var aVar = 5;
      print(topLevel);
      print(aVar);
      void c() {
        print(topLevel);
        print(aVar);
      }
    }
  }

  //* Lexical Scope is Preety Straight Forward --> if the varibale are declared on top the existing Function it may can access the the variables in the down of those functions.

  //! Lexical Closure.

  void f1(int b) {
    //! This will only exist in here.
    var a = 5;
    b = 6;
  }

  //! var a is gone after this
  f1(5);

  String Function(String) makeCar(String make) {
    var engine = '4.4 V8';
    return (model) => '$make $model $engine';
  }

  print(makeCar('BMW')('m5'));

  //* makeCar('BMW')('m5');
  //* First makeCar('BMW') → returns closure.
  //* Then ('m5') → executes closure with model = "m5".

  //* The returned function captures make and engine from makeCar’s lexical scope.
  //* Even though makeCar has finished execution, the closure keeps those variables alive in memory.

  //! Flutter Anology.
  // Widget Function(String) makeButton(String theme) {
  //   var baseStyle = TextStyle(fontSize: 18);

  //   return (label) => ElevatedButton(
  //         onPressed: () {},
  //         style: ElevatedButton.styleFrom(
  //           textStyle: baseStyle,
  //           backgroundColor: theme == "dark" ? Colors.black : Colors.white,
  //         ),
  //         child: Text(label),
  //       );
  // }

  // void main() {
  //   var darkButton = makeButton("dark");
  //   var lightButton = makeButton("light");

  //   runApp(MaterialApp(
  //     home: Scaffold(
  //       body: Column(
  //         children: [
  //           darkButton("Submit"),
  //           lightButton("Cancel"),
  //         ],
  //       ),
  //     ),
  //   ));
  // }

  //! Callable Class.
  var cc = A();
  cc();

  A()();
  //!* here First () call is for A -> Constructor and another call for the call()..
}

class A {
  void call() => print("I'm the Function");
  // other then call() other won't be called.
}

// void second(int Function(int) f, int a) {
//   print(f.call(a));
//   print(f(5));
// }

// int first(int a) {
//   return 5;
// }
