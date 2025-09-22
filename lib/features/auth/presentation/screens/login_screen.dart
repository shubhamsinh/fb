import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mis/core/session_variables.dart';
import 'package:mis/core/theme/app_colors.dart';
import 'package:mis/features/auth/logic/cubits/auth_cubit/auth_cubit.dart';
import 'package:mis/features/auth/logic/cubits/auth_cubit/auth_state.dart';
import 'package:mis/features/dashboard/presentation/screens/dashboard_screen.dart';

// It's good practice to create a separate widget for your text fields,
// as it makes the code more modular and reusable.
// This widget listens to the AuthCubit for password visibility.
class _PasswordField extends StatelessWidget {
  final TextEditingController controller;

  const _PasswordField({required this.controller});

  @override
  Widget build(BuildContext context) {
    // BlocBuilder is used here to rebuild only the suffix icon and obscureText
    // property when the state changes.
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final bool isObscure = context.read<AuthCubit>().isObscure;

        return TextFormField(
          controller: controller,
          obscureText: isObscure,
          cursorColor: AppColors.secondaryColor,
          maxLines: 1,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          textInputAction: TextInputAction.done,
          keyboardType: TextInputType.visiblePassword,
          decoration: _labelTextFieldDesign(
            labelText: 'Password',
            hintText: 'Enter password',
          ).copyWith(
            enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.borderColor),
            ),
            suffixIcon: InkWell(
              onTap: () {
                context.read<AuthCubit>().togglePasswordVisibility();
              },
              child: Icon(
                isObscure
                    ? Icons.visibility_off
                    : Icons.remove_red_eye_outlined,
                color: AppColors.lightTextColor,
                size: 20,
              ),
            ),
          ),
        );
      },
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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
            if (state is AuthSuccess) {
              SessionVariables.accessToken = state.token;
              print("token ${SessionVariables.accessToken}");
              // Handle navigation to the next screen here
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => DashboardScreen()),
              );
            }
          },
          child: GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/pacificLogo.jpeg", height: 120),
                    const SizedBox(height: 20),
                    _buildEmailTextField(context),
                    const SizedBox(height: 20),
                    _PasswordField(controller: passwordController),
                    const SizedBox(height: 20),
                    _buildLoginButton(context),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailTextField(BuildContext context) {
    return TextFormField(
      controller: emailController,
      decoration: _labelTextFieldDesign(
        labelText: 'Email',
        hintText: 'Enter email',
      ).copyWith(
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.borderColor),
        ),
      ),
      cursorColor: AppColors.secondaryColor,
      maxLines: 1,
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.emailAddress,
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        bool isLoading = state is AuthLoading;

        return InkWell(
          onTap:
              isLoading
                  ? null
                  : () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    // emailController.text = "webadmin@pacificabs.com";
                    // passwordController.text = "P@ssw0rd";
                    if (_checkValidation(context)) {
                      context.read<AuthCubit>().login(
                        emailController.text.trim(),
                        passwordController.text.trim(),
                      );
                    }
                  },
          child: Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color:
                  isLoading
                      ? AppColors.lightTextColor
                      : AppColors.secondaryColor,
            ),
            child: Center(
              child:
                  isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
            ),
          ),
        );
      },
    );
  }

  bool _isEmailValid(String email) {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&\'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    return emailRegex.hasMatch(email);
  }

  bool _checkValidation(BuildContext context) {
    if (emailController.text.trim().isEmpty) {
      _showSnackBar(context, "Please Enter Email");
      return false;
    } else if (!_isEmailValid(emailController.text.trim())) {
      _showSnackBar(context, "Please Enter a Valid Email");
      return false;
    } else if (passwordController.text.trim().isEmpty) {
      _showSnackBar(context, "Please Enter Password");
      return false;
    } else {
      return true;
    }
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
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
