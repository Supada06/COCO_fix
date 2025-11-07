import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class UserNameFieldWidget extends StatefulWidget {
  final TextEditingController controller;

  UserNameFieldWidget({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  _UserNameFieldWidgetState createState() => _UserNameFieldWidgetState();
}

class _UserNameFieldWidgetState extends State<UserNameFieldWidget> {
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
          labelText: 'ชื่อ - นามสุกล',
          hintText: 'กกก กอไก่',
          hintStyle: GoogleFonts.notoSansThai(
              color: Color.fromARGB(125, 66, 104, 63), fontSize: 15),
          labelStyle:
              GoogleFonts.notoSansThai(color: Color(0xFF42683F), fontSize: 18),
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
              borderRadius: BorderRadius.all(Radius.circular(10.0))),
        ),
        keyboardType: TextInputType.name,
        cursorColor: Color(0xFF42683F),
        cursorHeight: 20,
        cursorWidth: 1.5,
        autofillHints: [AutofillHints.name],
        onEditingComplete: () => TextInput.finishAutofillContext(),
        validator: (user) {
          if (user != null && !RegExp(r'^\D{1,20}$').hasMatch(user)) {
            return 'Enter not have numbers.';
          }
          return null;
        },
      ),
    );
  }
}
