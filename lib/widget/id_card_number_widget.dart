import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class IDCArdNumberFieldWidget extends StatefulWidget {
  final TextEditingController controller;

  const IDCArdNumberFieldWidget({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  _IDCArdNumberFieldWidgetState createState() =>
      _IDCArdNumberFieldWidgetState();
}

class _IDCArdNumberFieldWidgetState extends State<IDCArdNumberFieldWidget> {
  bool isHidden = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: TextFormField(
        controller: widget.controller,
        obscureText: isHidden,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            labelText: 'รหัสบัตรประชาชน',
            hintText: '1-1002-34526-32-6',
            hintStyle: GoogleFonts.notoSansThai(
                color: Color.fromARGB(125, 66, 104, 63), fontSize: 15),
            labelStyle: GoogleFonts.notoSansThai(
                color: Color(0xFF42683F), fontSize: 18),
            floatingLabelStyle: GoogleFonts.notoSansThai(
                color: Color(0xFF42683F), fontSize: 25.5),

            // เมื่อ focus คลิก
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 1.5, color: Color(0xFF340E0A)),
              borderRadius: BorderRadius.circular(10.0),
            ),
            //ไม่คลิก
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 1.0, color: Color(0xFF42683F)),
              borderRadius: BorderRadius.circular(10.0),
            ),
            errorBorder: const OutlineInputBorder(
                borderSide: BorderSide(width: 1.5, color: Color(0xFFB53A2F)),
                borderRadius: BorderRadius.all(Radius.circular(10.0))),
            focusedErrorBorder: const OutlineInputBorder(
                borderSide: BorderSide(width: 1.5, color: Color(0xFFB53A2F)),
                borderRadius: BorderRadius.all(Radius.circular(10.0)))),
        keyboardType: TextInputType.phone,
        cursorColor: Color(0xFF42683F),
        cursorHeight: 20,
        cursorWidth: 1.5,
        autofillHints: [AutofillHints.addressState],
        validator: (password) {
          String errorMessage = 'แบบฟอร์มไม่ถูกต้องได้เพียง';

          if (password!.isEmpty) {
            return 'กรุณากรอกเลขบัตร 13หลัก';
          } else if (!RegExp(r'^\d{13}$').hasMatch(password)) {
            return errorMessage;
          }

          return null;
        },
      ),
    );
  }

  void togglePasswordVisibility() => setState(() => isHidden = !isHidden);
}
