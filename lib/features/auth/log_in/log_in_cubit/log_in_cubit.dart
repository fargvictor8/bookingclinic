import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:firebase_auth/firebase_auth.dart';


part 'log_in_state.dart';

class LogInCubit extends Cubit<LogInState> {
  LogInCubit() : super(LogInInitial());

  final TextEditingController emilController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  final FirebaseAuth auth = FirebaseAuth.instance;
  bool obscureText = true;

  void toggleobscureText() {
    obscureText = !obscureText;

    emit(LogInInitial());
  }

  //      final credential =
  void login() async{
    if(formkey.currentState?.validate() == true){
      emit(LogInLoading());

      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emilController.text,
            password: passwordController.text
        );
        emit(LogInSuccess());
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          print('No user found for that email.');
        } else if (e.code == 'wrong-password') {
          print('Wrong password provided for that user.');
        }
        emit(LogInFailure(
            error: e.message ?? "An Error Occourred durring Login"
        ));
      } catch(e){
        emit(LogInFailure(
            error: e.toString()
        ));
      }
    }
  }

}
