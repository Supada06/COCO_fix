import 'package:flutter/material.dart';

class ButtonWidgetSingUp extends StatelessWidget {
  final String text;
  final VoidCallback onClicked;

  const ButtonWidgetSingUp({
    Key? key,
    required this.text,
    required this.onClicked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) => ElevatedButton(
        style: ElevatedButton.styleFrom(
          // maximumSize: Size.fromWidth(20),
          minimumSize: const Size.fromHeight(50),
          shape: const StadiumBorder(),
        ),
        onPressed: onClicked,
        child: FittedBox(
          child: Text(
            text,
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      );
}
