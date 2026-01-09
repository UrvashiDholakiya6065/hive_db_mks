// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
// import 'package:hive_db/appRoute/app_route.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   List<Map<String, dynamic>> userList = [];
//
//   @override
//   void initState() {
//     super.initState();
//     loadUserData();
//   }
//
//   Future<void> loadUserData() async {
//     var box = Hive.box('Boxes');
//     List data = box.get('userData', defaultValue: []);
// print('data : ${data}');
//     setState(() {
//       userList = List<Map<String, dynamic>>.from(
//         data.map((e) => Map<String, dynamic>.from(e)),
//       );
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Hive DB")),
//
//       body: userList.isEmpty
//           ? const Center(child: Text("Please first add your details"))
//           : ListView.builder(
//         itemCount: userList.length,
//         itemBuilder: (context, index) {
//           final user = userList[index];
//
//           return ListTile(
//             leading: CircleAvatar(
//               child: Text(user['name'][0].toUpperCase()),
//             ),
//             title: Text(user['name']),
//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(user['phone']),
//                 Text("Age: ${user['age']}"),
//               ],
//             ),
//             trailing: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 /// DELETE
//                 IconButton(
//                   icon: const Icon(Icons.delete),
//                   onPressed: () async {
//                     var box = Hive.box('Boxes');
//                     userList.removeAt(index);
//                     await box.put('userData', userList);
//                     setState(() {});
//                   },
//                 ),
//
//                 /// EDIT
//                 IconButton(
//                   icon: const Icon(Icons.edit),
//                   onPressed: () async {
//                     await Navigator.pushNamed(
//                       context,
//                       '/AddUserData',
//                       arguments: {
//                         'user': userList[index],
//                         'index': index,
//                       },
//                     );
//                     loadUserData();
//                   },
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//         appRoute.push('/AddUserData');
//           loadUserData();
//         },
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_db/appRoute/app_route.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // List<Map<String, dynamic>> userList = [];

  late Box userBox;

  @override
  void initState() {
    super.initState();
    userBox = Hive.box('userData');
    // loadUserData();
  }

  // void loadUserData() {
  //   for (int i = 0; i < userBox.length; i++) {
  //     final user = userBox.getAt(i)as Map<String, dynamic>;
  //     userList.add(user);
  //   }
  //   setState(() {});
  // }
  //
  // void loadUserData() {
  //   userList.clear();
  //   for (int i = 0; i < userBox.length; i++) {
  //     final user = userBox.getAt(i);
  //     userList.add(Map.from(user));
  //   }
  //
  //   setState(() {});
  // }

  // Future<void> loadUserData() async {
  //   var box = await Hive.openBox('Boxes');
  //   var data = box.get('userData');
  //   print('data : ${data}');
  //   setState(() {
  //     userList = List<Map<String, dynamic>>.from(
  //       data.map((e) => Map<String, dynamic>.from(e)),
  //     );
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hive DB"),
        actions: [IconButton(onPressed: () {
          appRoute.push('/ProfileScreen');
        }, icon: Icon(Icons.person))],
      ),
      body: userBox.isEmpty
          ? Center(child: Text("Please first add your details"))
          : ListView.builder(
              itemCount: userBox.length,
              itemBuilder: (context, index) {
                final user = userBox.getAt(index);
                return ListTile(
                  leading: CircleAvatar(child: Text(user['name'][0])),
                  title: Text(user['name']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user['phone']),
                      Text(
                        "Age: ${user['age']}",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () async {
                          userBox.deleteAt(index);
                          setState(() {});
                        },
                        icon: Icon(Icons.cancel_outlined),
                      ),
                      IconButton(
                        onPressed: () async {
                          await appRoute.push(
                            '/AddUserData',
                            extra: {'index': index},
                          );
                          // loadUsers();
                          setState(() {});
                        },
                        icon: Icon(Icons.edit),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await appRoute.push('/AddUserData');
          // loadUsers();
          setState(() {});
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
