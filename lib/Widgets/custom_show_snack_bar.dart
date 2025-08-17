import 'package:flutter/material.dart';

void CustomShowSnackBar(BuildContext context,{required String content}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(content),
    ),
  );
}
