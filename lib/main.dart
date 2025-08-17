import 'package:chat_app_revision3/Cubits/Chat_cubit/chat_cubit.dart';
import 'package:chat_app_revision3/Cubits/Register_Cubit/register_cubit.dart';
import 'package:chat_app_revision3/Cubits/Login_Cubit/login_cubit.dart';
import 'package:chat_app_revision3/Screens/login_page.dart';
import 'package:chat_app_revision3/my_bloc_observer.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Bloc.observer = MyBlocObserver();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => loginCubit()),
        BlocProvider(create: (context) => registerCubit()),
        BlocProvider(create: (context) => chatCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );
  }
}
