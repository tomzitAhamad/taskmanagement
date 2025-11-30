import 'package:flutter/material.dart';

class Scaffoldmsg {
  static void showMassage(BuildContext context, String massage) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(massage)));
  }
}
