import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  final FirebaseAuth auth = FirebaseAuth.instance;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscureText = true;
  void togglePassword() {
    obscureText = !obscureText;
    emit(SignUpInitial());
  }

  Future<void> signUp() async {
    emit(SignUpLoading());
    try {
      await auth.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      emit(SignUpSuccess());
    } on FirebaseAuthException catch (e) {
      emit(SignUpFailure(error: e.message ?? "Unknown error"));
    } catch (e) {
      emit(SignUpFailure(error: e.toString()));
    }
  }
}
