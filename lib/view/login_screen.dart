import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../controller/login_controller.dart';
import '../widget/password_widget.dart';
import '../widget/button_login_widget.dart';
import '../widget/username_widget.dart';
// final authController = AuthenticationController();

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  static const String title = 'COCO_Store';

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: title,
        home: LoginPage(),
      );
}

class LoginPage extends ConsumerStatefulWidget {
  //เพื่อเรียกใช้สเตท
  const LoginPage({super.key});
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(233, 243, 240, 213),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 720,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      decoration: ShapeDecoration(
                          color: Color(0xFFC7D3A8),
                          shape: ContinuousRectangleBorder(
                              borderRadius: BorderRadius.circular(50))),
                      width: 330,
                      height: 550,
                    ),
                    Form(
                        key: formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'เข้าสู่ระบบ',
                                  style: GoogleFonts.notoSansThai(
                                    fontSize: 25,
                                    color: Color(0xFF395144),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            //ชื่อ
                            Padding(
                              padding: const EdgeInsets.only(top: 30),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 100,
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: UserNameFieldWidget(
                                          controller: usernameController),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            //pw
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 150,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: PasswordFieldWidget(
                                        controller: passwordController),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: buildButton(),
                                ),
                              ],
                            )
                          ],
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildButton() => SizedBox(
        child: Container(
          margin: const EdgeInsets.only(top: 10),
          width: 300,
          height: 55,
          child: ButtonWidgetLog(
            text: 'เข้าสู่ระบบ',
            onClicked: () {
              final controller = LoginController(
                formKey: formKey,
                usernameController: usernameController,
                passwordController: passwordController,
                context: context,
              );
              controller.login();
            },
          ),
        ),
      );
}
