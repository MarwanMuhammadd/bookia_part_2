import 'package:bookia_store/feature/auth/data/models/auth_params.dart';
import 'package:bookia_store/feature/auth/data/repos/auth_repo.dart';
import 'package:bookia_store/feature/auth/presentation/cubit/auth_cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordConfirmationController = TextEditingController();

  Future<void> login() async {
    emit(AuthLoadingState());
    var params = AuthParams(
      password: passwordController.text,
      email: emailController.text,
    );
    var data = await AuthRepo.login(params);
    if (data != null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthFailureState("Error"));
    }
  }

  Future<void> register() async {
    emit(AuthLoadingState());
    var params = AuthParams(
      email: emailController.text,
      name: nameController.text,
      password: passwordController.text,
      passwordConfirmation: passwordConfirmationController.text,
    );
    var data = await AuthRepo.register(params);
    if (data != null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthFailureState("Error"));
    }
  }
}
