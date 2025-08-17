import 'package:chat_app_revision3/Cubits/Chat_cubit/chat_states.dart';
import 'package:chat_app_revision3/Models/chat_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class chatCubit extends Cubit<chatStates> {
  chatCubit() : super(chatInitialState());
  CollectionReference messages =
      FirebaseFirestore.instance.collection('messages');

  void chatSendCubitMethod(
      {required String message, required String emailAddress}) {
    try {
      messages.add({
        'message': message,
        'created_at': DateTime.now(),
        'id': emailAddress,
      });
    } catch (e) {
      emit(chatFailedState());
    }
  }

  void chatReseveCubitMethod() {
    try {
      messages.orderBy('created_at', descending: true).snapshots().listen(
        (event) {
          List<ChatModel> ChatModelList = [];
          for (var doc in event.docs) {
            ChatModelList.add(ChatModel.fromJson(doc.data()));
          }

          emit(chatSuccessState(ChatModelList: ChatModelList));
        },
      );
    } catch (e) {
      emit(chatFailedState());
    }
  }
}
