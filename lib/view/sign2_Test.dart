// import 'package:coco_store_mobile/view/main_screen.dart';
// import 'package:coco_store_mobile/widget/address_widget.dart';
// import 'package:coco_store_mobile/widget/button_login_widget.dart';
// import 'package:coco_store_mobile/widget/password_widget.dart';
// import 'package:coco_store_mobile/widget/phone_number_widget.dart';
// import 'package:coco_store_mobile/widget/username_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../controller/login_controller.dart';
// import '../dbHelper.dart/employee_db.dart';
// import '../model/login_response.dart';
// import '../widget/id_card_number_widget.dart';
// import 'dart:convert';
// import 'package:crypto/crypto.dart';

// class SignInScreen extends StatelessWidget {
//   final SignInController controller;
//   const SignInScreen({Key? key, required this.controller}) : super(key: key);

//   static const String title = 'COCO_Store';

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: title,
//       home: SignIn(controller: controller),
//     );
//   }
// }

// class SignIn extends StatefulWidget {
//   final SignInController controller;
//   const SignIn({Key? key, required this.controller}) : super(key: key);

//   @override
//   State<SignIn> createState() => _SignInState();
// }

// class SignInController {
// }

// class _SignInState extends State<SignIn> {
//   // final formKey = GlobalKey<FormState>();
//   // final usernameController = TextEditingController();
//   // final passwordController = TextEditingController();
//   // final phoneNumberController = TextEditingController();
//   // final addressController = TextEditingController();
//   // final idNumberController = TextEditingController();

//   // bool isChecked = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color.fromARGB(233, 243, 240, 213),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               SizedBox(
//                 height: 750,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     Container(
//                       decoration: ShapeDecoration(
//                           color: Color(0xFFC7D3A8),
//                           shape: ContinuousRectangleBorder(
//                               borderRadius: BorderRadius.circular(50))),
//                       width: 330,
//                       height: 600,
//                     ),
//                     Form(
//                         key: widget.controller.formKey,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(top: 90),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Text(
//                                     'เข้าสู่ระบบ',
//                                     style: GoogleFonts.notoSansThai(
//                                       fontSize: 25,
//                                       color: Color(0xFF395144),
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             //id
//                             Padding(
//                               padding: const EdgeInsets.only(top: 30),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   SizedBox(
//                                     height: 100,
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(top: 10),
//                                       child: UserNameFieldWidget(
//                                         controller: widget
//                                             .controller.usernameController,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             //pw
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 SizedBox(
//                                   height: 100,
//                                   child: Padding(
//                                     padding: const EdgeInsets.only(top: 5),
//                                     child: PasswordFieldWidget(
//                                       controller:
//                                           widget.controller.passwordController,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             //phone
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 SizedBox(
//                                   height: 100,
//                                   child: Padding(
//                                     padding: const EdgeInsets.only(top: 5),
//                                     child: PhoneNumberFieldWidget(
//                                       controller: widget
//                                           .controller.phoneNumberController,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             //address
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 SizedBox(
//                                   height: 100,
//                                   child: Padding(
//                                     padding: const EdgeInsets.only(top: 10),
//                                     child: AddressFieldWidget(
//                                       controller:
//                                           widget.controller.addressController,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             //idCardNumber
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 SizedBox(
//                                   height: 100,
//                                   child: Padding(
//                                     padding: const EdgeInsets.only(top: 10),
//                                     child: IDCArdNumberFieldWidget(
//                                       controller:
//                                           widget.controller.idNumberController,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 10),
//                                   child: widget.controller.buildButton(),
//                                 ),
//                               ],
//                             )
//                           ],
//                         )),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // void login() {
//   //   final form = formKey.currentState!;
//   //   if (form.validate()) {
//   //     final String username = usernameController.text;
//   //     final String password = passwordController.text;
//   //     final String phoneNumber = phoneNumberController.text;
//   //     final String address = addressController.text;
//   //     final String idNumber = idNumberController.text;

//   //     // Now you have the user registration data, you can update the database
//   //     // _updateDatabase(username, password, phoneNumber, address, idNumber);

//   //     Navigator.push(context, MaterialPageRoute(builder: (context) {
//   //       return MainScreen();
//   //     }));
//   //   }
//   // }

//   // String hashPassword(String password) {
//   //   final salt = 'your_salt'; // สร้าง salt สำหรับความปลอดภัยเพิ่มเติม
//   //   final codec = Utf8Codec();

//   //   final key = codec.encode('$password$salt');
//   //   final bytes = sha256.convert(key).bytes;
//   //   final hashedPassword = base64Encode(bytes);

//   //   return hashedPassword;
//   // }

//   // void _updateDatabase(
//   //   String username,
//   //   String password,
//   //   String phoneNumber,
//   //   String address,
//   //   String idNumber,
//   // ) async {
//   //   try {
//   //     // Connect to the MongoDB database
//   //     await EmployeeMongoDatabase.connect();

//   //     // Create a new instance of LoginModel with the user registration data
//   //     final newUser = LoginModel(

//   //       employeeId: null,
//   //       addressStaff: address,
//   //       idCard: idNumber,
//   //       img: '',
//   //       name: '',
//   //       password: hashPassword(password), // เข้ารหัสรหัสผ่าน
//   //       telStaff: phoneNumber,
//   //       username: username,
//   //       v: 0,
//   //     );

//   //     // Convert the LoginModel instance to JSON
//   //     final newUserJson = newUser.toJson();

//   //     // Insert the newUserJson data into the user collection
//   //     await EmployeeMongoDatabase.userCollection.insert(newUserJson);

//   //     // Print success message
//   //     print('User data added to the database successfully');

//   //     // Close the database connection
//   //     await EmployeeMongoDatabase.db.close();
//   //   } catch (e) {
//   //     // Handle any errors that occur during the process
//   //     print('Error updating database: $e');
//   //   }
//   // }
// }
