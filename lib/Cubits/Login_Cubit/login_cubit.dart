import 'package:chat_app_revision3/Cubits/Login_Cubit/login_states.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class loginCubit extends Cubit<loginStates> {
  loginCubit() : super(loginInitialState());

  Future<void> loginCubitMethod(
      {required String emailAddress, required String password}) async {
    emit(loginLoadingState());
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailAddress, password: password);

      emit(loginSuccessState());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(loginFailedState(errMessage: 'user-not-found'));
      } else if (e.code == 'wrong-password') {
        emit(loginFailedState(errMessage: 'wrong-password'));
      }
    } catch (e) {
      emit(loginFailedState(errMessage: 'Some thing went wrong'));
    }
  }
}
