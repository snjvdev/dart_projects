//! String name = 'san';

// name value(san) assigned to is An Object instantiated from class String

// but  instance of class been created -> somthing like these ->  Car car = Car(make:'BMW'); // Person person = Person(name: 'san');

// but why does dart allows to instantiate basic objects like int, string, etc..,

// for Performance and ease of use...

// easily create object by LITERALS

// string LITERALS
// int LITERALS
// List LITERALS

// int a = 5; --> constant values.

//! int id = 1;
//! List<int> list = [1,2,3];

//? What are Dart built-in types?

//? Are there other DART TYPES?

void main(List<String> arguments) {
  //* Dart Built in Types are nothing but an in built methods that dart offers which was on the Dart Core Library, so it does not need to be imported.

  // 1. Numbers(num,int,double)
  // 2. Strings (string)
  // 3. Lists(list)
  // 4. Booleans(bool)
  // 5. Sets(set)
  // 6. Maps (Map)
  // 7. Runes (Runes)
  // 8. The null value (Null)
  // 9. Object
  // 10. Future & Stream
  // 11. Iterable
  // 12. Never
  // 13. dynamic
  // 14. void

  //! Numbers (num, int, double)

  // num --> int, double

  // Meaning -> int and double are the subclasses of Class num.

  // 1. int and double are, in fact, numbers, meaning that the methods from inside the num class are completely accessible to both int and double types.
  // 2. int and double are special enough to reimplement some of num's existing methods, by bringing some abstraction and extra functionalities to the base num class.
  // 3. The num type, can host both int and double values, the operators and methods inside will work at the same time on both int and double types.

  int a = 5;
  int b = 10;

  print(a + b);

  double c = 2.2;
  double d = 5.0;

  print(c + d);

  print(a + c);

  // even if above int + double can have an addition things and etc., why doesn't it have the num as for Numbers, why int and double

  // okay on this topic why only the num class exists in first place -> because int have an specific functions --> like the int.isEven or int.isOdd these can't be performed on the double, so -> the in the first place its been segeregatted.

  // num number = 6;
  // number.isOdd; --> these can't be performed , so -> its have an two seperate type

  String s = '5';

  int integer = int.parse(s);
  double dl = double.parse(s);
  num n = num.parse(s);

  print('$integer $dl $n');

  String s1 = integer.toString();
  String s2 = dl.toString();
  String s3 = n.toString();

  print('$s1 $s2 $s3');

  // but some methods could work on the both int and double variables as well...

  // Eg: ->

  int clampedIntOutput = integer.clamp(2, 6); // 6
  double clampedDobleOutput = dl.clamp(1.4, 5.7); // 1.4
  num clamperNumOutput = n.clamp(3, 70); // 3
  var result = 7.clamp(5, 10.0); // 10.0

  //* Clamp is basically an method that will be helpful when the given input of an value is in the range between clamp values()
  //* -> if that falls on those range it returns the same value but not gives which one comes nears.

  print(clamperNumOutput);
  print(clampedDobleOutput);
  print(clampedIntOutput);
  print(result);

  num e = 14.7;

  // Ceil Methods gives an values lowerbound
  int ceiledVlaue = e.ceil();
  // Floor Methods gives an values Higherbound
  int flooredValue = e.floor();
  // Round Methods gives an values which ever is nearest.
  int roundValue = e.round();

  print(
    '''Ceil of $e : $ceiledVlaue \nRound of $e :  $roundValue \nFloor of $e :  $flooredValue''',
  );

  // anyways while dividing an odd numbers gives an double values but -> using truncting method it will be rounded off.
  num f = 3 ~/ 2;

  print(f);

  // By using an tilted symbol before the division gives an values well rounded off.

  //! Strings

  // Strings are at there core - code units or characters

  String name = 'Sanjeevi';
  String name1 = "It's Sanjeevi";
  //! here if string do have any symbold -> it cant be printed or o/p is not correct ->
  //! but when its quoted with double quotes it will be resolved, does not neeed to use the double quotes use \ in it.
  String name2 = 'It\'s Sanjeevi';

  double temperature = 25.4;
  String celcius = 'celcius';

  String name3 =
      'Today\'s Weather is $temperature degrees ${celcius.toUpperCase()}';

  // here $temperature in this string literals will be like -> temperature.toString();
  // and aswell as we can use the celcius string methods like .touppercase

  String name4 = 'Hello';
  String name5 = 'Sanjeevi';
  String simpleConcatenation =
      'Hello'
      'Sanjeevi';
  String plusConcatenation = name4 + name5;

  String intro = "Hello, everyone! \nI'm Sanjeevi";

  String intro2 = '''Hello Everyone!
I'm Sanjeevi
''';

  String rawString = r"Hello Everyone! \n I'm Sanjeevi";
  print(rawString);

  String unicodeExample = "Here's the rose emoji: \u{1F339}";
  print(unicodeExample);

  String constant1 = 'yes';
  String constant2 = 'yes';

  print(constant1.hashCode);
  print(constant2.hashCode);

  //! Every String Literals are constant values here the String hashcode will be same

  //* Boolean
  // True
  // False

  bool b1 = true;

  if (b1) {
    print(true);
  }

  if (3 > 2) {
    print('3 is greater than 2');
  }

  int b2 = 5;
  String b3 = 'Sanjeevi';
  String? b4;

  // if(b2){
  //   print('');
  // }

  // if(b3){
  //   print('');
  // }
  // if(b4){
  //   print('');
  // }

  //! Here this type are not been used as an -> conditions as the b2,b3 and b4 are the type of different types... so conditional can't be made.

  if (b2 != 0) {
    print('b2 is not an Zero');
  }

  if (b3.isNotEmpty) {
    print('b3 is NotEmpty');
  }
  if (b4 != null) {
    print('b4 is not a null');
  }

  //! Lists

  // The List are the most Common Collection in any Language

  // List -> Ordered Group of Objects

  List<int> list = [1, 2, 3];
  //* List is basically an Iterable Objects -> means elements in the list can iterable and traversed
  //? Iterable? -> Collection of elements that can be Traversed (iterated) one by one
  //* It does not store data itself, but provides a way to step through a sequence of values.
  //? Traversal = Going through all elements step by step.

  //* DART lIST USES THE ZERO bASED inDEXES

  print(list[0]);
  //! First Value
  print(list.length - 1);
  //! Last Value

  // list is an Generic class

  List<bool> booleans = [true, true, false];

  List<ListA> listOfObjects = [ListA(), ListA(), ListA()];

  // List<> listOfIntegersAndDouble = [2,3.4,5.0];
  // Does the the List Contains Object of different types?

  List<dynamic> listOfIntegersAndDouble = [2, 3.4, 5.0];
  // yes using the dynamic type it will assign the values on the run time

  // other then it can be like
  List<Object> complexList = [1, 2.3, 'Sanjeevi'];

  // but it does not hold the the type of Nullable Objects.

  List<Object?> complexList1 = [1, 2, 'Sanjeevi', null];

  // while Using the Object? which is an Mother of every Type could Hold, every type that it needed.

  var integerValue = complexList1[0] as int;
  var stringValue = complexList1[2] as String;
  var nullValue = complexList1[3] as Null;

  // So, using the Object? if it needs to be accessed  then it has to defined the type while accessing it

  // so, better to use it with an -> defined type

  List<int> list1 = [1, 2, 3];
  //Cant contain the Nullable Objects.
  List<int?> list2 = [1, 2, null];
  // can contain null values on the list
  List<int>? list3 = null;
  // can't contain the nullable value, but whole list can be nullable.
  List<int?>? list4 = [1, 2, null];
  // can contain the nullable value and whole list as nullable.

  List<int> list5 = [];
  List<int> list6 = List.empty();
  List<int> list7 = List.filled(3, 3);
  List<int> list8 = [1, 2, 3];
  List<int> list9 = List.unmodifiable(list8);

  List<int> list10 = List.generate(3, (index) => index);

  List<int> list11 = [1, 2, 3];

  list11.add(4);

  List<int> list12 = [...list11];
  // here its using an spread operator where it could adds the other list onto the empty or other lists. insert multiple values into the collection.

  //! ...
  //! ..
  //! .

  // What about the .. means?

  //! . & .?
  //* . operator can be used on object to access class fields and objects.

  // int dot = 5;
  // print(a.isEven);

  // print(a?.isEven);
  //* If may be a is null so, class field won't called, even though if its used with an combination of -> ! anyway it will access the class fields.

  //! .. & ?.. (Cascade Operator)

  // as name implies its used to call multiple methods or fields on an object like an cascade one after another.

  List<int> cascade = [1, 0, 2];
  cascade.sort();
  cascade = cascade.reversed.toList();
  cascade.addAll([4, 5, 3]);
  cascade.sort();
  // cascade = cascade.reversed.toList();
  cascade = cascade.map((e) => e + 1).toList();

  print(cascade);
  // output --> [1,2,3,4,5,6];

  List<int> cascade1 = [1, 2, 0]
    ..sort()
    ..reversed
    ..addAll([4, 5, 3])
    ..sort()
    // ..reversed
    ..map((e) => e + 1);

  print(cascade1);
  // output --> [0,1,2,3,4,5];

  // above both are same but why does it have different Outputs???

  // its because of Map Function and the Reversed function cause its have an toList onto it, but with cascade operator it can't be done.

  //* Sort and addall method having method returning a void, but map and reversed methods calling Iterable methods you view on hovering the both.

  //* they are imitating the object and directly on the goo...list is getting changed on the fly. However -> Map methods generating the iterables from our list appling changes to our element.,
  //* so, it can find new elements on the list, and also using toList() which assigning the elements to the list.

  //! so, How the cascade list need to be used efficiently on the list.

  List<int> cascade2 =
      (([1, 2, 0]..sort()).reversed.toList()
          ..addAll([4, 5, 6])
          ..sort())
        ..map((e) => e + 1).toList();
  print(cascade2);

  //* in above the while using an toList or method returning an valid return type must use an () around
  //* the already defined method which is an valid point here...

  //! ... & ...? (Spread Operator)

  //* Other two dot null aware operators been used before the dots like ?.. && ?. but here spread aware operators using the null on after the dot operator.

  var so = [1, 2, 3];
  var so1 = [4, 5];
  var so3 = null;
  var so2 = [...so, ...so1, ...?so3];

  print(so2);

  //* another option that Dart Offers is Collection if and Collection for.

  bool salesActive = true;
  List<String> salesMenu = ["Offer1", "Offer2"];
  List<String> menu = [
    'Home',
    'Store',
    'About',
    'Search',
    //! this is an Conditional Operator which it can be used on the -> collection where its could be like -> conditions to check and decide the string.
    if (salesActive) 'Offers',
    if (salesActive)
      //! Same as above if collection is used , and addition to it -> for been used, so -> the items can be iterable and return an items in it...
      for (var items in salesMenu) items,
  ];

  // Using these we link them together and get an amazing output out of it..

  //! Sets

  //* Sets are pretty similar to the list to some extent -> Sets ~= Lists

  //* Sets -> Collections Containing UnOrdered Unique Objects
  //* List -> Collections Containing Ordered Non-unique Objects

  List<int> li = [1, 2, 1];
  li.add(3);
  li.add(2);
  print(li);
  //! Output -> [1, 2, 1, 3, 2] so, list have an non-unique item with Ordered List.

  Set<int> set = {1, 2, 3};

  set.add(2);
  set.add(1);
  print(set);

  //! Output -> {1, 2, 3} so, set have an unique item with unOrdered elements.

  //* Comparing with the List What Methods could Offer ->

  var set1 = Set();
  //* it could create an Empty Set without the value in it.

  print(set1);

  Set<String> set2 = {'Hello', 'Sanjeevi'};

  //* It Could create with or without empty set literals

  var setA = {}; // This is a Map, not a Set!
  var setB = <String>{}; // Empty Set<String>
  var setC = Set<String>(); // Empty Set<String>

  var setD = {1, 2, 3};
  print(setD);

  var setE = <int>{1, 2, 3};
  print(setE);

  //? Why can't we use an var set = {}.

  //* because by default {} -> will be assigned a type of Map, so -> <int>{} these needs
  //* to be mentioned to make the type syntax to be on as the Set.

  var set3 = {1, 2, 3};
  var set4 = {2, 3, 4};

  var intersect = set3.intersection(set4);
  var union = set3.union(set4);
  var difference = set3.difference(set4);

  print("$intersect $union $difference");

  // intersection → Common elements in both sets.

  // union → All unique elements from both sets combined.

  // difference → Elements in the first set that are not in the second set.

  //! Maps

  //* Map is an Object that associates Keys and Values -> Both Keys and Values can be any type of Object, one key and value like JSON.

  var map = {};
  var map1 = {1: 2, 2: 3, 3: 4};
  var map2 = Map();
  map2['name'] = 'Sanjeevi';
  map2['value'] = '6';

  print(map2);

  var map3 = {};
  var map4 = {1: 2};
  map3.addEntries([MapEntry(1, 2), MapEntry('ds', 'dssss')]);
  // map4.addEntries([MapEntry('ds', 'jnd')]);

  print(map4);

  var map5 = {...map4};
  print(map5);

  //! Runes

  //? What is Runes ?

  //* Runes are the Collection containing all DECIMAL UNICODE CODE POINTS (integer value uniquely identifying a given UNICODE CHARACTER from inside a String) of a String  -> code point of a UNICODE CHARACTER has been ENCODED to a 16 bit CODE UNIT (HEXADECIMAL CODE POINT)
  //* EVEN IF Strings are -> a sequence of UTF-16 code units -> the unit of storage of an ENCODED CODE POINT -> code point of a UNICODE CHARACTER has been ENCODED to a 16 bit CODE UNIT (HEXADECIMAL CODE POINT)
  //! String s = "Hello"; -> 'H' -> 0048 'e' -> 0065 'l' ->006C 'l' -> 006c 'o';

  //* Feature                   	    String	                                                    Runes
  //* What it represents	    A sequence of UTF-16 code units	                      A sequence of Unicode code points
  //* How stored.        	    Internally as UTF-16	                                As integers representing Unicode points
  //* Example	                "Hello"	                                              H=72, e=101, l=108, o=111
  //* Special case	          Emoji → 2 code units in String, but 1 rune	          Handles full character properly

  var runes = Runes(
    'hello',
  ).map((e) => e.toRadixString(16).padLeft(4, '0')).toList();
  print(runes);

  String hello = '\u{0048}\u{0065}\u{006c}\u{006c}\u{006f}}';
  print(hello);
  String roseEmoji = '\u{1F339}';
  print(roseEmoji);


}

class ListA {}
