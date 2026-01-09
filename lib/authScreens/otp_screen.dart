import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:hive_db/appRoute/app_route.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();

  final String correctOtp = "123456";

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text("OTP Verification")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Enter 6 digit OTP",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),
            Text(
              "OTP sent to your mobile number",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 30),

            Pinput(
              controller: otpController,
              length: 6,
              keyboardType: TextInputType.number,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  border: Border.all(color: Colors.blue, width: 2),
                ),
              ),
              onCompleted: (pin) {
                print("Entered OTP: $pin");
              },
            ),

            SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (otpController.text == correctOtp) {
                    appRoute.go('/HomeScreen'); // or ProfileScreen
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Invalid OTP")),
                    );
                  }
                },
                child: Text("Verify OTP"),
              ),
            ),

            SizedBox(height: 20),

            TextButton(
              onPressed: () {
                otpController.clear();
              },
              child: Text("Resend OTP"),
            ),
          ],
        ),
      ),
    );
  }
}
