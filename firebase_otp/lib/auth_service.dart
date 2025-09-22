import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_otp/home_screen.dart';
import 'package:firebase_otp/otp_screen.dart';
import 'package:flutter/material.dart';

class AuthMethod {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String> signUpUser({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      if (email.isEmpty || password.isEmpty || name.isEmpty) {
        return "Please enter all fields";
      }
      UserCredential cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // await _firestore.collection("users").doc(cred.user?.uid).set({
      //   "name": name,
      //   "uid": cred.user?.uid,
      //   "email": email,
      //   "createdAt": FieldValue.serverTimestamp(),
      // });
      return 'success';
    } catch (e) {
      return e.toString();
    }
  }

  Future<String> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      if (email.isEmpty || password.isEmpty) {
        return "Please enter all fields";
      }
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return 'success';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        return 'Wrong password provided for that user.';
      }
      return e.toString();
    } catch (e) {
      return e.toString();
    }
  }

  //send verification code
  Future<void> sendVerificationCode({
    required BuildContext context,
    required String phoneNumber,
  }) async {
    try {
      print(phoneNumber);
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (phoneAuthCredential) async {
          print("Completed $phoneAuthCredential");
          await _auth.signInWithCredential(phoneAuthCredential);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen()),
          );
        },
        verificationFailed: (error) {
          print(error.toString());
          if (error.code == 'invalid-phone-number') {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('The provided phone number is not valid.'),
              ),
            );
          }
        },
        codeSent: (verificationId, forceResendingToken) {
          print("Code sent $verificationId");
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return OtpScreen(verificationId: verificationId);
              },
            ),
          );
        },
        codeAutoRetrievalTimeout: (verificationId) {
          print("Timeout $verificationId");
          // Handle code auto-retrieval timeout
        },
      );
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
  }) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: "121212",
      );
      await _auth.signInWithCredential(credential);
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
