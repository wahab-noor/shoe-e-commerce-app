import 'package:flutter/material.dart';

PreferredSizeWidget customAppBar({
  required Widget? passLeftWidget,
  required Widget? passMidWidget,
  required List<Widget>? passRightWidget,
  required Color bgColor,
}) {
  return AppBar(
    backgroundColor: bgColor,
    centerTitle: true,
    leading: Padding(
      padding: const EdgeInsets.only(left: 10,top: 10),
      child: passLeftWidget,
    ),
    title: passMidWidget,
    actions: passRightWidget
  );
}