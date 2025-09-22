import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mis/core/session_variables.dart';
import 'package:mis/features/auth/data/repositories/auth_repository.dart';
import 'package:mis/features/auth/logic/cubits/auth_cubit/auth_state.dart';
import 'package:mis/features/auth/presentation/screens/login_screen.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final AuthRepository authRepository = AuthRepository();
  bool isObscure = true;

  void login(String email, String password) async {
    try {
      emit(AuthLoading());
      final result = await authRepository.login(email, password);
      if (result["ResponseStatus"] == 'success') {
        emit(AuthSuccess(token: result["ResponseData"]["Token"]));
      } else {
        emit(AuthError(message: 'Invalid email or password'));
      }
    } catch (e) {
      log("inside catch $e");
      emit(AuthError(message: e.toString()));
    }
  }

  void resetPassword(String password) async {
    try {
      emit(AuthLoading());
      final result = await authRepository.resetPasseword(password);
      if (result["ResponseStatus"] == 'success') {
        // emit(AuthSuccess(token: result["ResponseData"]["Token"]));
        Get.offAll(() => const LoginScreen());
      } else {
        emit(AuthError(message: 'Invalid email or password'));
      }
    } catch (e) {
      log("inside catch $e");
      emit(AuthError(message: e.toString()));
    }
  }

  void togglePasswordVisibility() {
    isObscure = !isObscure;
    // Emitting a specific state here is optional but can be useful for debugging.
    // The main change is the `isObscure` field which is accessed by the BlocBuilder.
    emit(ObscureText(value: isObscure));
  }
}
