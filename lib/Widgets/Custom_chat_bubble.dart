import 'package:chat_app_revision3/Models/chat_model.dart';
import 'package:flutter/material.dart';

class CustomChatBubble extends StatelessWidget {
  const CustomChatBubble({super.key, required this.ChatModelObject});

  final ChatModel ChatModelObject;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          child: Padding(
            padding: const EdgeInsets.only(top: 10, right: 10, left: 10),
            child: Text(
              ChatModelObject.message,
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
          height: 50,
          decoration: BoxDecoration(
            color: Color(0xff1C387F),
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
        ),
      ),
    );
  }
}

class CustomChatBubbleForFriend extends StatelessWidget {
  const CustomChatBubbleForFriend({super.key, required this.ChatModelObject});

  final ChatModel ChatModelObject;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          child: Padding(
            padding: const EdgeInsets.only(top: 10, right: 10, left: 10),
            child: Text(
              ChatModelObject.message,
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
          height: 50,
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 127, 28, 36),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
        ),
      ),
    );
  }
}
