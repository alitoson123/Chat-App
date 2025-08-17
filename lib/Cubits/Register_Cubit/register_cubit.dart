import 'package:chat_app_revision3/Cubits/Register_Cubit/register_states.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class registerCubit extends Cubit<registerStates> {
  registerCubit() : super(registerInitialState());

  Future<void> registerCubitMethod(
      {required String firstName,
      required String emailAddress,
      required String password}) async {
    emit(registerLoadingState());
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailAddress,
        password: password,
      );

      emit(registerSuccessState());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        emit(registerFailedState(
            errMessage: 'The password provided is too weak.'));
      } else if (e.code == 'email-already-in-use') {
        emit(registerFailedState(
            errMessage: 'The account already exists for that email.'));
      }
    } catch (e) {
      emit(registerFailedState(errMessage: 'Some thing went wrong'));
    }
  }
}


