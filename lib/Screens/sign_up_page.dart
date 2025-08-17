import 'package:chat_app_revision3/Cubits/Register_Cubit/register_cubit.dart';
import 'package:chat_app_revision3/Cubits/Register_Cubit/register_states.dart';
import 'package:chat_app_revision3/Screens/chat_page.dart';
import 'package:chat_app_revision3/Widgets/custom_button.dart';
import 'package:chat_app_revision3/Widgets/custom_gesture_detector.dart';
import 'package:chat_app_revision3/Widgets/custom_show_snack_bar.dart';
import 'package:chat_app_revision3/Widgets/custom_text_field.dart';
import 'package:chat_app_revision3/Widgets/navigator.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignUpPage extends StatelessWidget {
  String? firstName;

  String? emailAddress;

  String? password;

  GlobalKey<FormState> mykey2 = GlobalKey();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<registerCubit, registerStates>(
      listener: (context, state) {
        if (state is registerSuccessState) {
          navigator(
            context,
            returnwidget: ChatPage(
              emailAddress: emailAddress!,
            ),
          );
          CustomShowSnackBar(context, content: 'Successfully signup');
          isLoading = false;
        } else if (state is registerLoadingState) {
          isLoading = true;
        } else if (state is registerFailedState) {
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
              key: mykey2,
              child: ListView(
                children: [
                  Image.asset('assets/images/download (11).png', height: 230),
                  Center(
                    child: Text(
                      'Chat App',
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.only(left: 13),
                    child: Row(
                      children: [
                        Text(
                          'Sign Up',
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                  CustomTextField(
                    hintText: 'First name',
                    onChanged: (value) {
                      firstName = value;
                    },
                  ),
                  CustomTextField(
                    hintText: 'Email',
                    onChanged: (value) {
                      emailAddress = value;
                    },
                  ),
                  CustomTextField(
                    hintText: 'Password',
                    onChanged: (value) {
                      password = value;
                    },
                  ),
                  SizedBox(height: 10),
                  CustomButton(
                    textbutton: 'Sign Up',
                    onpressed: () async {
                      if (mykey2.currentState!.validate()) {
                        BlocProvider.of<registerCubit>(context)
                            .registerCubitMethod(
                                firstName: firstName!,
                                emailAddress: emailAddress!,
                                password: password!);
                      }
                    },
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('I\'m already have an account'),
                      CustomGestureDetector(
                        theText: 'Login',
                        ontap: () {
                          Navigator.pop(context);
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
