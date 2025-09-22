import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_otp/auth_service.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatefulWidget {
  final String verificationId;
  OtpScreen({super.key, required this.verificationId});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await AuthMethod().verifyOtp(
              verificationId: widget.verificationId,
              smsCode: "454545",
            );
          },
          child: Text("Verify OTP"),
        ),
      ),
    );
  }
}
