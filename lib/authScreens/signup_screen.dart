import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_db/appRoute/app_route.dart';

import '../commonWidgets/input_decoration.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  Box? userAuthBox;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userAuthBox=Hive.box('authUser');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              commonTextField(
                label: "Name",
                icon: Icons.person,
                type: TextInputType.name,
                controller: nameController,
                requiredMsg: "Please enter your name",
              ),
              SizedBox(height: 20),
              commonTextField(
                label: "Email",
                icon: Icons.email,
                type: TextInputType.emailAddress,
                controller: emailController,
                requiredMsg: "Please enter your email",
              ),
              SizedBox(height: 20),
              commonTextField(
                label: "Password",
                icon: Icons.lock,
                type: TextInputType.visiblePassword,
                controller: passwordController,
                requiredMsg: "Please enter your password",
                obscureText: true,
              ),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print("Name: ${nameController.text}");
                      print("Email: ${emailController.text}");
                      print("Password: ${passwordController.text}");

                      final userData={
                        'name':nameController.text,
                        'email':emailController.text,
                        'password':passwordController.text,
                      };

                      userAuthBox!.put('authUser',userData);
                      setState(() {});
                      appRoute.go('/OtpScreen');
                    }
                  },
                  child: Text("Signup"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
