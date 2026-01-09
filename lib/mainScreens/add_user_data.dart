import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_db/commonWidgets/input_decoration.dart';
import 'package:hive_db/appRoute/app_route.dart';

class AddUserData extends StatefulWidget {
  final int? index;

  const AddUserData({super.key,  this.index});

  @override
  State<AddUserData> createState() => _AddUserDataState();
}

class _AddUserDataState extends State<AddUserData> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    userBox = Hive.box('userData');
    print("User Box ::::- $userBox}");
    if (widget.index != null) {
      final user = userBox!.getAt(widget.index!);
      nameController.text = user!['name'];
      phoneController.text = user!['phone'];
      ageController.text = user!['age'];
    }
  }
  Box? userBox;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text("Add your details")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              commonTextField(
                label: "Enter your name",
                icon: Icons.person,
                type: TextInputType.name,
                controller: nameController,
                requiredMsg: "Please enter your name",
              ),

               SizedBox(height: 24),

              commonTextField(
                label: "Enter your mobile No.",
                icon: Icons.phone,
                type: TextInputType.phone,
                controller: phoneController,
                requiredMsg: "Please enter your mobile No.",
              ),

               SizedBox(height: 24),

              commonTextField(
                label: "Enter your age",
                icon: Icons.person,
                type: TextInputType.number,
                controller: ageController,
                requiredMsg: "Please enter your age",
              ),

               SizedBox(height: 36),

              SizedBox(
                width: 200,
                child: ElevatedButton(
                  // onPressed: () async {
                  //   if (!_formKey.currentState!.validate()) return;
                  //
                  //   // Open Hive box
                  //   var box = await Hive.openBox('userData');
                  //
                  //   // Get current users list
                  //   List users = box.get('userData', defaultValue: []);
                  //
                  //   if (widget.user != null && widget.index != null) {
                  //     // UPDATE EXISTING USER
                  //     users[widget.index!] = {
                  //       'id': widget.user!['id'], // keep same id
                  //       'name': nameController.text,
                  //       'phone': phoneController.text,
                  //       'age': ageController.text,
                  //     };
                  //   } else {
                  //     // ADD NEW USER
                  //     users.add({
                  //       'id': DateTime.now().millisecondsSinceEpoch.toString(),
                  //       'name': nameController.text,
                  //       'phone': phoneController.text,
                  //       'age': ageController.text,
                  //     });
                  //   }
                  //
                  //   // Save back to Hive
                  //   await box.put('userData', users);
                  //
                  //   // Close screen
                  //   appRoute.pop();
                  //
                  //   print("ALL USERS => ${box.values.toList()}");
                  // },

                    onPressed: () {
                      if (!_formKey.currentState!.validate()) return;

                      final data = {
                        'name': nameController.text,
                        'phone': phoneController.text,
                        'age': ageController.text,
                      };
                      if (widget.index != null) {
                        userBox!.putAt(widget.index!, data);
                      } else {
                        userBox!.add(data);
                      }
                      appRoute.pop();
                    },
                    style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(

                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    userBox != null ? "Update" : "Submit",
                    style:  TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
