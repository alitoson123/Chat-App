import 'package:chat_app_revision3/Cubits/Chat_cubit/chat_cubit.dart';
import 'package:chat_app_revision3/Cubits/Chat_cubit/chat_states.dart';
import 'package:chat_app_revision3/Models/chat_model.dart';
import 'package:chat_app_revision3/Widgets/Custom_chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key, required this.emailAddress});

  final String emailAddress;
  ScrollController Controller = ScrollController();
  TextEditingController controller = TextEditingController();
  List<ChatModel> ChatModelList = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Chat app',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Image.asset('assets/images/download.jpg', height: 60),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<chatCubit, chatStates>(
              listener: (context, state) {
                if (state is chatSuccessState) {
                  ChatModelList = state.ChatModelList;
                }
              },
              builder: (context, state) {
                return ListView.builder(
                  reverse: true,
                  controller: Controller,
                  itemCount: ChatModelList.length,
                  itemBuilder: (context, index) {
                    if (ChatModelList[index].id == emailAddress) {
                      return CustomChatBubble(
                        ChatModelObject: ChatModelList[index],
                      );
                    } else {
                      return CustomChatBubbleForFriend(
                        ChatModelObject: ChatModelList[index],
                      );
                    }
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: TextField(
              controller: controller,
              onSubmitted: (value) {
                BlocProvider.of<chatCubit>(context).chatSendCubitMethod(
                  emailAddress: emailAddress,
                  message: value,
                );
                controller.clear();
                Controller.animateTo(
                  Controller.position.minScrollExtent,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );
              },
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.send),
                hintText: 'enter your message',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SizedBox(height: 17),
        ],
      ),
    );
  }
}
