import 'package:chat_app_revision3/Cubits/Chat_cubit/chat_cubit.dart';
import 'package:chat_app_revision3/Cubits/Login_Cubit/login_cubit.dart';
import 'package:chat_app_revision3/Cubits/Login_Cubit/login_states.dart';
import 'package:chat_app_revision3/Screens/chat_page.dart';
import 'package:chat_app_revision3/Screens/sign_up_page.dart';
import 'package:chat_app_revision3/Widgets/custom_button.dart';
import 'package:chat_app_revision3/Widgets/custom_gesture_detector.dart';
import 'package:chat_app_revision3/Widgets/custom_show_snack_bar.dart';
import 'package:chat_app_revision3/Widgets/custom_text_field.dart';
import 'package:chat_app_revision3/Widgets/navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  String? emailAddress;
  String? password;
  GlobalKey<FormState> myKey = GlobalKey();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<loginCubit, loginStates>(
      listener: (context, state) {
        if (state is loginSuccessState) {
          BlocProvider.of<chatCubit>(context).chatReseveCubitMethod();
          navigator(
            context,
            returnwidget: ChatPage(
              emailAddress: emailAddress!,
            ),
          );
          CustomShowSnackBar(context, content: 'Successfully login');
          isLoading = false;
        } else if (state is loginLoadingState) {
          isLoading = true;
        } else if (state is loginFailedState) {
          CustomShowSnackBar(context, content: state.errMessage);
          isLoading = false;
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: isLoading,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: Form(
              key: myKey,
              child: ListView(
                children: [
                  Image.asset('assets/images/download (11).png', height: 270),
                  Center(
                    child: Text(
                      'Chat App',
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(left: 13),
                    child: Row(
                      children: [
                        Text(
                          'Login',
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                  CustomTextField(
                    hintText: 'Email',
                    onChanged: (value) {
                      emailAddress = value;
                    },
                  ),
                  CustomTextField(
                    obscureText1: true,
                    hintText: 'Passwoed',
                    onChanged: (value) {
                      password = value;
                    },
                  ),
                  SizedBox(height: 10),
                  CustomButton(
                    textbutton: 'Login',
                    onpressed: () {
                      if (myKey.currentState!.validate()) {
                        try {
                          BlocProvider.of<loginCubit>(context).loginCubitMethod(
                              emailAddress: emailAddress!, password: password!);
                        } catch (e) {
                          print('error');
                        }
                      }
                    },
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Don\'t have an account?'),
                      CustomGestureDetector(
                        theText: 'Sign Up',
                        ontap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return SignUpPage();
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
