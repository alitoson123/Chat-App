import 'package:chat_app_revision3/Models/chat_model.dart';

class chatInitialState extends chatStates {}

class chatSuccessState extends chatStates 
{
  List<ChatModel> ChatModelList;

  chatSuccessState({required this.ChatModelList});
}

class chatFailedState extends chatStates {}

abstract class chatStates {}
