import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'main_screen.dart';

class FinishScreen extends StatefulWidget {
  final int employeeId; // เพิ่มตัวแปร employeeId
  final int productId;
  const FinishScreen(
      {Key? key, required this.employeeId, required this.productId})
      : super(key: key);

  @override
  State<FinishScreen> createState() => _FinishScreenState();
}

class _FinishScreenState extends State<FinishScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'image/icon_gif.gif',
                  width: 150,
                  height: 150,
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'ชำระเงินเรียบร้อย',
                  style: GoogleFonts.notoSansThai(
                    fontSize: 22, // ปรับขนาดตรงนี้
                    color: Color(0xFF4E6C50),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10, top: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF4E6C50),
                        disabledBackgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5.00,
                        shadowColor: Colors.white60,
                      ),
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return MainScreen(
                            employeeId: widget.employeeId,
                            // productId: widget.productId,
                          );
                        }));
                      },
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      )),
    );
  }
}
