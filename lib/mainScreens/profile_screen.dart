import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Box? userAuthBox;
  Map? currentUser;

  @override
  void initState() {
    super.initState();
    userAuthBox = Hive.box('authUser');
    currentUser = userAuthBox!.get('authUser');
  }

  @override
  Widget build(BuildContext context) {
    if (currentUser == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Your Profile")),
        body: Center(child: Text("No user logged in")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Your Profile")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${currentUser!['name']}", style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text("Email: ${currentUser!['email']}", style: TextStyle(fontSize: 20)),
            // SizedBox(height: 10),
            // Text("Password: ${currentUser!['password']}", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
