import 'package:firebase_otp/auth_service.dart';
import 'package:firebase_otp/home_screen.dart';
import 'package:firebase_otp/my_button.dart';
import 'package:firebase_otp/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  AuthMethod _authMethod = AuthMethod();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  String countryCode = '+91';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              autocorrect: false,
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(),
                labelText: 'Email',
              ),
            ),
            SizedBox(height: 20),
            TextField(
              autocorrect: false,
              controller: passwordController,
              obscureText: true,
              keyboardType: TextInputType.visiblePassword,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock_outline_rounded),
                border: OutlineInputBorder(),
                labelText: 'Password',
              ),
            ),
            SizedBox(height: 20),
            MyButton(
              onTap: () async {
                String res = await _authMethod.loginUser(
                  email: emailController.text,
                  password: passwordController.text,
                );
                if (res == "success") {
                  //show snackbar
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Login Success")));
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return HomeScreen();
                      },
                    ),
                  );
                } else {
                  print(res);
                }
              },
              buttonText: "Login",
              color: Colors.blue,
            ),
            SizedBox(height: 20),
            Text("OR"),
            SizedBox(height: 20),
            IntlPhoneField(
              controller: phoneController,
              initialCountryCode: "IN",
              onCountryChanged: (value) {
                setState(() {
                  countryCode = value.dialCode;
                });
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Phone number',
              ),
            ),
            SizedBox(height: 20),
            MyButton(
              onTap: () {
                _authMethod.sendVerificationCode(
                  context: context,
                  phoneNumber: "$countryCode${phoneController.text}",
                );
                // if (res == "success") {
                //   //show snackbar
                //   ScaffoldMessenger.of(
                //     context,
                //   ).showSnackBar(SnackBar(content: Text("Login Success")));
                //   Navigator.pushReplacement(
                //     context,
                //     MaterialPageRoute(
                //       builder: (context) {
                //         return HomeScreen();
                //       },
                //     ),
                //   );
                // } else {
                //   print(res);
                // }
              },
              buttonText: "Get OTP",
              color: Colors.blue,
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Spacer(),
                Text("Don't have an account? "),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return SignupScreen();
                        },
                      ),
                    );
                  },
                  child: Text(
                    "SignUp",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
