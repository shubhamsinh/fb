import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mis/core/api/api.dart';
import 'package:mis/core/session_variables.dart';
import 'package:mis/core/theme/app_colors.dart';
import 'package:mis/core/toast_message.dart';
import 'package:mis/features/auth/logic/cubits/auth_cubit/auth_cubit.dart';
import 'package:mis/features/auth/logic/cubits/auth_cubit/auth_state.dart';
import 'package:mis/features/auth/presentation/screens/login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool obscure = true;
  bool obscureCon = true;
  // callResetPasswords() async {
  //   // showLoader();
  //   Map<String, String> body = {
  //     'newPassword': passwordController.text.trim(),
  //     'confirmPassword': confirmPasswordController.text.trim(),
  //   };

  //   final response = await apiProvider.postAfterAuth(
  //       parameter: jsonEncode(body),
  //       url: EndPoints.baseURL + EndPoints.resetPass);
  //   print("1234 res = $response ");
  //   if (response["ResponseStatus"] == 'failure') {
  //     // closeLoader();
  //     // showErrorToast(message: response["Message"]);
  //   } else {
  //     // closeLoader();
  //     // SessionVariable.accessToken = '';
  //     Get.offAll(() => const LoginScreen());
  //     // showErrorToast(message: response["Message"]);
  //   }
  // }

  API api = API();

  Future resetPasseword(String password) async {
    try {
      log('Bearer ${SessionVariables.accessToken}');
      dio.Response response = await api.sendRequest.post(
        'api/authresetpassword',
        options: dio.Options(
          headers: {'Authorization': 'Bearer ${SessionVariables.accessToken}'},
        ),
        data: {'newPassword': password, 'confirmPassword': password},
      );
      var responseJson = json.decode(response.data.toString());
      if (responseJson["ResponseStatus"] == 'failure') {
        showErrorToast(message: responseJson["Message"]);
      } else {
        showSuccessToast(
          message: "Password changed successfully, Please login again",
          showForLongTime: true,
        );
        Get.offAll(() => const LoginScreen());
      }
      print(responseJson);
    } catch (e) {
      throw e;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.black),
        title: const Text(
          'Change Password',
          style: TextStyle(color: AppColors.textColor),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 100,
              child: Image.asset('assets/images/pacificLogo.jpeg'),
            ),
            SizedBox(height: 20),
            getTextField(
              controller: passwordController,
              hintText: "New Password",
              isPass: true,
              obscureText: obscure,
              onTapSuffix: () {
                setState(() {
                  obscure = !obscure;
                });
              },
              keyboardType: TextInputType.visiblePassword,
              labelText: 'New Password',
            ),
            SizedBox(height: 20),
            getTextField(
              controller: confirmPasswordController,
              obscureText: obscureCon,
              hintText: "Confirm Password",
              isPass: true,
              onTapSuffix: () {
                setState(() {
                  obscureCon = !obscureCon;
                });
              },
              keyboardType: TextInputType.visiblePassword,
              labelText: 'Confirm Password',
            ),
            SizedBox(height: 20),
            InkWell(
              onTap: () {
                if (validatePasswords(
                  passwordController.text.trim(),
                  confirmPasswordController.text.trim(),
                )) {
                  resetPasseword(passwordController.text.trim());
                }
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColors.secondaryColor,
                ),
                child: Center(
                  child: Text(
                    "Reset Password",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).padding.top + 100),
          ],
        ),
      ),
    );
  }

  bool validatePasswords(String newPassword, String confirmPassword) {
    final passwordPattern = RegExp(r'^(?=.*[A-Z])(?=.*[!@#$%^&*])(?=.{8,})');

    if (newPassword.isEmpty) {
      showErrorToast(message: 'Please Enter New Password');
      return false;
    } else if (confirmPassword.isEmpty) {
      showErrorToast(message: 'Please Confirm Password');
      return false;
    } else if (newPassword != confirmPassword) {
      showErrorToast(message: 'Passwords do not match');
      return false;
    } else if (!passwordPattern.hasMatch(newPassword)) {
      showErrorToast(
        message:
            'Password must be at least 8 characters long, contain at least one uppercase letter, and one special character',
      );
      return false;
    } else {
      return true;
    }
  }

  TextFormField getTextField({
    required TextEditingController controller,
    String hintText = '',
    String labelText = '',
    TextInputType keyboardType = TextInputType.name,
    bool isPass = false,
    bool obscureText = false,
    Function()? onTapSuffix,
  }) {
    return TextFormField(
      controller: controller,
      onChanged: (value) {},
      obscureText: isPass ? obscureText : false,
      decoration: _labelTextFieldDesign(
        labelText: labelText,
        hintText: hintText,
      ).copyWith(
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.borderColor),
        ),
        suffixIcon:
            !isPass
                ? null
                : InkWell(
                  onTap: () {
                    if (onTapSuffix != null) {
                      onTapSuffix();
                    }
                  },
                  child:
                      obscureText
                          ? const Icon(
                            Icons.remove_red_eye_outlined,
                            color: AppColors.lightTextColor,
                            size: 20,
                          )
                          : const Icon(
                            Icons.visibility_off,
                            color: AppColors.lightTextColor,
                            size: 20,
                          ),
                ),
      ),
      cursorColor: AppColors.secondaryColor,
      maxLines: 1,
      onTapOutside: (_) => FocusScope.of(Get.context!).unfocus(),
      textInputAction: TextInputAction.done,
      keyboardType: keyboardType,
    );
  }

  InputDecoration _labelTextFieldDesign({
    required String labelText,
    String hintText = '',
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: AppColors.textColor,
      ),
      contentPadding: const EdgeInsets.only(
        bottom: 10,
        top: 10,
        left: 20,
        right: 20,
      ),
      floatingLabelBehavior: FloatingLabelBehavior.always,
      label: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: " $labelText ",
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.darkGrey,
              ),
              children: const [
                TextSpan(
                  text: '* ',
                  style: TextStyle(color: AppColors.redColor),
                ),
              ],
            ),
          ],
        ),
      ),
      labelStyle: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: AppColors.textColor,
      ),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.secondaryColor),
      ),
      border: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.secondaryColor),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.secondaryColor),
      ),
    );
  }
}
