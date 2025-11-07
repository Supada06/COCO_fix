import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckboxWidget extends StatefulWidget {
  final ValueChanged<bool?> onChanged;

  const CheckboxWidget({super.key, required this.onChanged});

  @override
  State<CheckboxWidget> createState() => _CheckboxWidgetState();
}

class _CheckboxWidgetState extends State<CheckboxWidget> {
  bool? isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 50,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 5),
                      child: Text(
                        'นับแล้ว?',
                        style: GoogleFonts.notoSansThai(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF362706),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Column(
                  children: [
                    Transform.scale(
                        scale: isChecked!
                            ? 1.2
                            : 1.0, // เพิ่มขนาดให้ใหญ่ขึ้นเมื่อ isChecked เป็น true
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              isChecked = !(isChecked ?? false);
                            });
                          },
                          child: Checkbox(
                            side: BorderSide(
                                color: Color(0xFF2C1919),
                                strokeAlign: 2,
                                width: 2),
                            value: isChecked,
                            onChanged: (bool? value) {
                              setState(() {
                                isChecked = value ?? false;
                              });
                            },
                            activeColor: Colors.green, // สีเขียวเมื่อถูกเลือก
                            checkColor:
                                Colors.white, // สีของเครื่องหมายเช็คเป็นสีขาว
                          ),
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
