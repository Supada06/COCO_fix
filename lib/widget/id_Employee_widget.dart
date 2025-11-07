import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class IdEmployeeWidget extends StatefulWidget {
  final TextEditingController controller;

  const IdEmployeeWidget({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  _IdEmployeeWidget createState() => _IdEmployeeWidget();
}

class _IdEmployeeWidget extends State<IdEmployeeWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: TextFormField(
        textInputAction: TextInputAction.next,
        onFieldSubmitted: (value) {
          // เมื่อกด Enter ในช่องนี้
          FocusScope.of(context).nextFocus(); // ย้ายไปยังช่องถัดไป
        },
        controller: widget.controller,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            labelText: 'ชื่อผู้ใช้',
            hintText: 'กอไก่',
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
            // error
            errorBorder: const OutlineInputBorder(
                borderSide: BorderSide(width: 1.5, color: Color(0xFFB53A2F)),
                borderRadius: BorderRadius.all(Radius.circular(10.0))),
            focusedErrorBorder: const OutlineInputBorder(
                borderSide: BorderSide(width: 1.5, color: Color(0xFFB53A2F)),
                borderRadius: BorderRadius.all(Radius.circular(10.0)))),
        keyboardType: TextInputType.text,
        cursorColor: Color(0xFF42683F),
        cursorHeight: 20,
        cursorWidth: 1.5,
        onEditingComplete: () => TextInput.finishAutofillContext(),
        validator: (password) {
          String errorMessage = 'กรุณากรอกรหัสพนักงาน';

          if (password != null &&
              !RegExp(r'^(?=.*[A-Za-z0-9]).+$').hasMatch(password)) {
            return errorMessage;
          }

          return null;
        },
      ),
    );
  }
}
