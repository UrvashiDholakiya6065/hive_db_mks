import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_db/appRoute/app_route.dart';

import '../commonWidgets/input_decoration.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  late Box userAuthBox;

  @override
  void initState() {
    super.initState();
    userAuthBox = Hive.box('authUser');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              commonTextField(
                label: "Email",
                icon: Icons.email,
                type: TextInputType.emailAddress,
                controller: emailController,
                requiredMsg: "Please enter email",
              ),
              SizedBox(height: 20),

              commonTextField(
                label: "Password",
                icon: Icons.lock,
                type: TextInputType.visiblePassword,
                controller: passwordController,
                requiredMsg: "Please enter password",
                obscureText: true,
              ),
              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {

                    if (!_formKey.currentState!.validate()) return;

                    final savedUser = userAuthBox.get('authUser');


                    if (savedUser['email'] == emailController.text &&
                        savedUser['password'] == passwordController.text) {

                      appRoute.go('/OtpScreen');
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Invalid email or password")),
                      );
                    }
                  },
                  child: Text("Login"),
                ),
              ),

              SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  appRoute.go('/SignupScreen');
                },
                child: Text("Don't have an account? Signup"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
