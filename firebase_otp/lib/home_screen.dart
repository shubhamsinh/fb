import 'package:firebase_otp/auth_service.dart';
import 'package:firebase_otp/login_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AuthMethod authMethod = AuthMethod();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            // await authMethod.signOut();
            // Navigator.pushReplacement(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) {
            //       return LoginScreen();
            //     },
            //   ),
            // );
          },
          child: Text("Logout"),
        ),
      ),
    );
  }
}
