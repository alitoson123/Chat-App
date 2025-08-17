import 'package:flutter/material.dart';

void navigator(BuildContext context, {required Widget returnwidget}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return returnwidget;
        },
      ),
    );
  }