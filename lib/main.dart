// import 'package:flutter/material.dart';

// void main() {
//   // Map<String, dynamic> user = {
//   //   "firstName": "Waqas",
//   //   "lastName": "Ahmad",
//   //   "semester": 2,
//   //   "role": "Student",
//   //   "address": {"street": 2, "houseNo": 5},
//   // };

//   // print("Keys: ${user.keys}");
//   // print("Values: ${user.values}");
//   //print(user["address"]["houseNo"]);
//   List<int> marksList = [50, 60, 70, 80, 90];

//   // for (int i = 0; i < 5; i++) {
//   //   marksList[i] = marksList[i] + 10;
//   // }

//   // // print(marksList);
//   // List updatedList = marksList.map((value) => value + 10).toList();

//   // print(marksList);
//   // print(updatedList);

//   List<Map<String, dynamic>> data = [
//     {
//       "firstName": "Waqas",
//       "lastName": "Ahmad",
//       "semester": 2,
//       "role": "Student",
//       "sections": ["A", "B", "C"],
//     },
//     {
//       "firstName": "Aleena",
//       "lastName": "Batool",
//       "semester": 2,
//       "role": "Student",
//       "sections": ["X", "Y", "Z"],
//     },
//     {
//       "firstName": "Mosawir",
//       "lastName": "Shah",
//       "semester": 10,
//       "role": "Instructor",
//       "sections": ["Q", "R", "S"],
//     },
//   ];

//   List<UserModel> userData = data
//       .map((mapObject) => UserModel.fromMapToDart(mapObject))
//       .toList();

//   for (var obj in userData) {
//     print(obj.sections);
//   }
//   // for (var mapObj in userData) {
//   //   print(mapObj);
//   // }

//   runApp(MyApp());
// }

// class UserModel {
//   String firstName;
//   String lastName;
//   int semester;
//   String role;
//   List<String> sections;

//   UserModel({
//     required this.firstName,
//     required this.lastName,
//     required this.semester,
//     required this.role,
//     required this.sections,
//   });

//   //Factory Constructor
//   factory UserModel.fromMapToDart(Map<String, dynamic> mapObject) {
//     return UserModel(
//       firstName: mapObject["firstName"],
//       lastName: mapObject["lastName"],
//       semester: mapObject["semester"],
//       role: mapObject["role"],
//       sections: List<String>.from(mapObject["sections"]),
//     );
//   }
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: Scaffold(backgroundColor: Colors.amber));
//   }
// }

// //double addition({required int a, required int b, required double d}) {
// //   double c = a + b + d;

// //   return c;
// // }

// // String getName(String name) {
// //   return name;
// // }

// // class Car {
// //   //Instance variables
// //   String number = "XY6054";
// //   String carColor = "RedColor";

// //   //Parameterize Constructor
// //   Car() {
// //     //  print("Object has created");
// //   }

// //   //Methods
// //   breakCar() {
// //     print("Car Stopped.");
// //   }

// //   move() {
// //     print("Car which have $carColor and $number is moving");
// //   }
// // }

// // class SportsCar extends Car {
// //   int extraGearrs = 5;

// //   @override
// //   move() {
// //     super.move();
// //     print("Sports Car is moving very Fast");
// //   }
// // }
// // // List<String> names = ["Aleena", "Amjad ali", "Waqas khan"];

// //   // List<int> ages = [21, 35, 18];

// //   // // for (int i = 0; i < 3; i++) {
// //   // //   print("Name $i: ${names[i]} and his/her age ${ages[i]}");
// //   // // }

// //   // // Map (key - Value) Pair

// //   // Map<String,dynamic> data = {"Name": "Haseena", "Age": 19, "Adress": "Peshawar"};
// //   // print(data["Name"]);

// //   // // SportsCar sp = SportsCar();
// //   // // sp.move();

// //   // // double result = addition(a: 20,d: 30.4, b: 30, );
// //   // // double mult = result * 2;

// //   // // print("Result : $mult");

// //   // // String n = getName("Saeer");
// //   // // print("Name: $n");

// //   // // //double b = 25.5;
// //   // // // String name = "Waqas";

// //   // // // bool isTrue = true;

// //   // // // if (a > 30) {
// //   // // //   print("A > or equal 30");
// //   // // // } else if (a == 30) {
// //   // // //   print("Alina is a Good girl");
// //   // // // } else {
// //   // // //   print("Hey");
// //   // // // }

// //   // // // switch (a) {
// //   // // //   case 20:
// //   // // //     print("a =20");
// //   // // //   case 30:
// //   // // //     print("a=30");
// //   // // //   default:
// //   // // //     print("No, Matched value found");
// //   // // // }
// //   // // // int i = 10;
// //   // // // do {
// //   // // //   //Sentinel Value
// //   // // //   print("Alina is a good student $i Yes");
// //   // // // } while (i != 10);
// //   // // // i++;
import 'package:apis_01/api_service.dart';
import 'package:apis_01/post_model.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(PostScreen());
}

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  ApiService apiService = ApiService();

  List<PostModel> postList = [];

  getData() async {
    final data = await apiService.getPostApi();
    setState(() {
      postList = data;
    });
  }

  @override
  initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("POSTS"), centerTitle: true),
        backgroundColor: Colors.blue[100],
        body: postList.isEmpty
            ? Center(child: CircularProgressIndicator(color: Colors.red))
            : Container(
                height: double.infinity,
                width: double.infinity,
                child: ListView.builder(
                  itemCount: postList.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Center(
                            child: Text(postList[index].id.toString()),
                          ),
                        ),
                        title: Text(
                          postList[index].title.toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        subtitle: Text(postList[index].body.toString()),
                      ),
                    );
                  },
                ),
              ),
      ),
    );
  }
}
