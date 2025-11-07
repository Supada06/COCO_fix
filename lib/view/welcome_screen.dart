// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widget/button_login_widget.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  static const String title = 'COCO_Store';

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: title,
        home: Welcome(),
      );
}

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _welcomeScreenState();
}

class _welcomeScreenState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(233, 243, 240, 213),
      body: SafeArea(
          child: Container(
        height: double.maxFinite,
        margin: const EdgeInsets.only(top: 80),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: <Widget>[
            //logo
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Align(
                alignment: Alignment.topCenter,
                child: Image.asset(
                  "image/Logo.png",
                  height: 130,
                ),
              ),
            ),
            Padding(padding: EdgeInsets.only(top: 30)),
            Text(
              'COCO STORE',
              style: GoogleFonts.notoSansThai(
                  color: Color(0xFF0B2701),
                  fontWeight: FontWeight.w600,
                  fontSize: 35),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 200),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [buildButton()],
                  ),
                ],
              ),
            )
          ],
        ),
      )),
    );
  }

  Widget buildButton() => SizedBox(
        child: Container(
          margin: const EdgeInsets.only(top: 10),
          width: 300,
          height: 50,
          child: ButtonWidgetLog(
            text: 'เข้าสู่ระบบ',
            onClicked: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return LoginScreen();
              }));
            },
          ),
        ),
      );
  // Widget buildSigninButton() => SizedBox(
  //       child: Container(
  //         margin: const EdgeInsets.only(top: 10),
  //         width: 300,
  //         height: 50,
  //         child: ButtonWidgetLog(
  //           text: 'ลงทะเบียน',
  //           onClicked: () {
  //             Navigator.push(context, MaterialPageRoute(builder: (context) {
  //               return SignInScreen();
  //             }));
  //           },
  //         ),
  //       ),
  //     );
}
