import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AddressFieldWidget extends StatefulWidget {
  final TextEditingController controller;

  AddressFieldWidget({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  _AddressFieldWidgetState createState() => _AddressFieldWidgetState();
}

class _AddressFieldWidgetState extends State<AddressFieldWidget> {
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
            labelText: 'ที่อยู่',
            hintText: '101/11 ถ.บางใหญ่ ต.บางใหญ่ อ.เมือง จ.นนทบุรี 10110',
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
        cursorColor: Color(0xFF42683F),
        cursorHeight: 20,
        cursorWidth: 1.5,
        onEditingComplete: () => TextInput.finishAutofillContext(),
        keyboardType: TextInputType.streetAddress,
        autofillHints: [AutofillHints.addressCityAndState],
        validator: (address) {
          if (address != null && !RegExp(r'\w$').hasMatch(address)) {
            return 'Enter a valid address ';
          }
          return null;
        },
      ),
    );
    // hintText: 'Enter Name Here',
  }
}
