import 'package:flutter/foundation.dart';

int expensiveCalc(int value) {
  var result = 0;
  for (int i = 0; i < 10000000; i++) {
    result += value;
  }
  return result;
}

abstract class ABC {
  void add();

  void sub() {
    print("Sub called...");
  }
}

mixin Walk {
  void walk() {
    print("Walking...");
  }
}

class A extends ABC with Walk {
  static int count = 0;
  @override
  void add() {
    print("Add called...");
  }

  static void increment() {
    count++;
  }
}

extension StringExtensions on String {
  bool get isPalindrome {
    return this == split('').reversed.join('');
  }
}

Future<void> main() async {
  // print("level".isPalindrome);
  // A a = A();
  // a.walk();
  // a.sub();
  // a.add();
  // var result = await compute(expensiveCalc, 100);
  // print(result);

  // //find the duplicate numbers
  // List<int> numbers = [1, 2, 2, 3, 3, 4, 5];
  // var tmpList = [];
  // for (int i = 0; i < numbers.length; i++) {
  //   if (!tmpList.contains(numbers[i])) {
  //     tmpList.add(numbers[i]);
  //   } else {
  //     print("Duplicate number is ${numbers[i]}");
  //   }
  // }
  // print(tmpList);
  List<int> lst = [1, 2, 3, 4, 5];
  var lst2 = lst.fold(100, (a, b) {
    return a + b;
  });
  print(lst2);

  // List num = [
  //   1,
  //   2,
  //   3,
  //   [
  //     3,
  //     [
  //       4,
  //       5,
  //       [6, 7],
  //     ],
  //     6,
  //     7,
  //   ],
  //   5,
  // ];
  // List lst1 = [];
  // getList(List lst) {
  //   for (var item in lst) {
  //     if (item is int) {
  //       lst1.add(item);
  //     } else {
  //       getList(item);
  //     }
  //   }
  // }

  // getList(num);
  // print(lst1);

  //create a single list with all elements
  // List num2 =
  //     num.expand(
  //       (e) => e is List ? e : [e],
  //     ).expand((e) => e is List ? e : [e]).toList();
  // Set set = num2.toSet();
  // print(set.toList());

  // Iterable<int> count(int n) sync* {
  //   for (var i = 1; i <= n; i++) {
  //     yield i;
  //   }
  // }

  // var numbers = [1, 3, 0, 2];
  // print(numbers.expand(count).toList());
}

// import 'package:flutter/material.dart';
// import 'package:sqflite_task/login_screen.dart';
// import 'package:sqflite_task/signup_screen.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // TRY THIS: Try running your application with "flutter run". You'll see
//         // the application has a purple toolbar. Then, without quitting the app,
//         // try changing the seedColor in the colorScheme below to Colors.green
//         // and then invoke "hot reload" (save your changes or press the "hot
//         // reload" button in a Flutter-supported IDE, or press "r" if you used
//         // the command line to start the app).
//         //
//         // Notice that the counter didn't reset back to zero; the application
//         // state is not lost during the reload. To reset the state, use hot
//         // restart instead.
//         //
//         // This works for code too, not just values: Most code changes can be
//         // tested with just a hot reload.
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const SignupScreen(),
//     );
//   }
// }
