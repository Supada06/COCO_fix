import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ButtonWidgetLog extends StatelessWidget {
  final String text;
  final VoidCallback onClicked;

  const ButtonWidgetLog({
    Key? key,
    required this.text,
    required this.onClicked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) => ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          backgroundColor: const Color(0xFF4E6C50),
          // background,
        ),
        onPressed: onClicked,
        child: FittedBox(
          fit: BoxFit.fitHeight,
          child: Text(
            text,
            style: GoogleFonts.notoSansThai(fontSize: 20, color: Colors.white),
          ),
        ),
      );
}
