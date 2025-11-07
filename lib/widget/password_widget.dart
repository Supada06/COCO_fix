import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class PasswordFieldWidget extends StatefulWidget {
  final TextEditingController controller;

  const PasswordFieldWidget({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  _PasswordFieldWidgetState createState() => _PasswordFieldWidgetState();
}

class _PasswordFieldWidgetState extends State<PasswordFieldWidget> {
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
            labelText: 'รหัสผ่าน',
            hintText: '12345678',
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
            suffixIcon: IconButton(
              icon: isHidden
                  ? Icon(Icons.visibility_off)
                  : Icon(Icons.visibility),
              color: Color(0xFF42683F),
              onPressed: togglePasswordVisibility,
            ),
            errorBorder: const OutlineInputBorder(
                borderSide: BorderSide(width: 1.5, color: Color(0xFFB53A2F)),
                borderRadius: BorderRadius.all(Radius.circular(10.0))),
            focusedErrorBorder: const OutlineInputBorder(
                borderSide: BorderSide(width: 1.5, color: Color(0xFFB53A2F)),
                borderRadius: BorderRadius.all(Radius.circular(10.0)))),
        keyboardType: TextInputType.visiblePassword,
        cursorColor: Color(0xFF42683F),
        cursorHeight: 20,
        cursorWidth: 1.5,
        autofillHints: [AutofillHints.password],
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

  void togglePasswordVisibility() => setState(() => isHidden = !isHidden);
}
