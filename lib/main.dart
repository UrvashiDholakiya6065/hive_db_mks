
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_db/appRoute/app_route.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  await Hive.openBox('userData');
  await Hive.openBox('authUser');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRoute,
      title: 'Hive User Data',
      debugShowCheckedModeBanner: false,
      // home: UserDataPage(),
    );
  }
}




class UserDataPage extends StatefulWidget {
  @override
  _UserDataPageState createState() => _UserDataPageState();
}

class _UserDataPageState extends State<UserDataPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  Box? userBox;
  int? editingIndex;

  @override
  void initState() {
    super.initState();
    userBox = Hive.box('userData');
  }

  // Add or update user
  void saveUser() {
    if (_formKey.currentState!.validate()) {
      final user = {
        'name': nameController.text,
        'phone': phoneController.text,
        'age': ageController.text,
      };

      if (editingIndex == null) {
        // Add new user
        userBox!.add(user);
      } else {
        // Update existing user
        userBox!.putAt(editingIndex!, user);
        editingIndex = null; // reset after editing
      }

      // Clear form
      nameController.clear();
      phoneController.clear();
      ageController.clear();

      setState(() {}); // refresh UI
    }
  }

  // Delete user
  void deleteUser(int index) {
    userBox!.deleteAt(index);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hive User Data')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Form to add/edit user
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(labelText: 'Name'),
                    validator: (val) =>
                    val!.isEmpty ? 'Enter Name' : null,
                  ),
                  TextFormField(
                    controller: phoneController,
                    decoration: InputDecoration(labelText: 'Phone'),
                    keyboardType: TextInputType.phone,
                    validator: (val) =>
                    val!.isEmpty ? 'Enter Phone' : null,
                  ),
                  TextFormField(
                    controller: ageController,
                    decoration: InputDecoration(labelText: 'Age'),
                    keyboardType: TextInputType.number,
                    validator: (val) =>
                    val!.isEmpty ? 'Enter Age' : null,
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: saveUser,
                    child: Text(editingIndex == null ? 'Add User' : 'Update User'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: userBox!.listenable(),
                builder: (context, Box box, _) {
                  if (box.isEmpty) {
                    return Center(child: Text('No Users Added'));
                  }
                  return ListView.builder(
                    itemCount: box.length,
                    itemBuilder: (context, index) {
                      final user = box.getAt(index) as Map;
                      return Card(
                        child: ListTile(
                          title: Text(user['name']),
                          subtitle:
                          Text('Phone: ${user['phone']}, Age: ${user['age']}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  // Fill form with existing data
                                  nameController.text = user['name'];
                                  phoneController.text = user['phone'];
                                  ageController.text = user['age'];
                                  editingIndex = index;
                                  setState(() {});
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () => deleteUser(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
