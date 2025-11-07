import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
// Mobile No ต้องมี 10 ตัวและขึ้นต้นด้วย “0”

class PhoneNumberFieldWidget extends StatefulWidget {
  final TextEditingController controller;

  PhoneNumberFieldWidget({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  _PhoneNumberFieldWidgetState createState() => _PhoneNumberFieldWidgetState();
}

class _PhoneNumberFieldWidgetState extends State<PhoneNumberFieldWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: TextFormField(
        controller: widget.controller,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            labelText: 'เบอร์โทร',
            hintText: '0909901234',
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
        onEditingComplete: () => TextInput.finishAutofillContext(),
        autofillHints: [AutofillHints.telephoneNumber],
        validator: (mobile) {
          if (mobile != null && !RegExp(r'^(0?)+\d{10}$').hasMatch(mobile)) {
            return 'Enter maxlimit. 10 characters. 0XXXXXXXXX ';
          }
          return null;
        },
      ),
    );
    // hintText: 'Enter Name Here',
  }
}
