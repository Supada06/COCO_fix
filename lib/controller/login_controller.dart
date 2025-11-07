import 'dart:convert';
import 'package:bcrypt/bcrypt.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
import '../repository/activity_log.dart';
import '../repository/employee_db.dart';
import '../view/main_screen.dart';
import '../view/welcome_screen.dart';

class LoginController {
  final GlobalKey<FormState> formKey;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final BuildContext context;
  String username = ''; // ตัวแปร global หรือ state สำหรับเก็บค่า username
  int employeeId = 0; // ตัวแปร global หรือ state สำหรับเก็บค่า employeeId
  // int productId = 0;

  // Constructor
  LoginController({
    required this.formKey,
    required this.usernameController,
    required this.passwordController,
    required this.context,
  });

  // Method to compare passwords
  Future<bool> comparePassword(String username, String enteredPassword) async {
    try {
      // ดึงข้อมูลผู้ใช้จากฐานข้อมูล MongoDB
      await EmployeeMongoDatabase.openConnection(); // Ensure connection is open
      final user = await EmployeeMongoDatabase.userCollection.findOne({
        r'$or': [
          {'Username': username},
          {'username': username},
        ]
      });

      if (user != null) {
        // ✅ รองรับทั้ง Password และ password
        final storedHashedPassword = user['Password'] ??
            user['password']; // ดึงค่า employeeId จากข้อมูลผู้ใช้

        // ✅ แปลง Employee_ID จาก string → int
        if (user['Employee_ID'] is String) {
          employeeId = int.tryParse(user['Employee_ID']) ?? 0;
        } else {
          employeeId = user['Employee_ID'] ?? 0;
        }

        // เปรียบเทียบรหัสผ่านโดยใช้ Bcrypt
        final isPasswordCorrect =
            BCrypt.checkpw(enteredPassword, storedHashedPassword);

        // แสดงข้อความบนคอนโซลถ้ารหัสผ่านถูกต้อง
        if (isPasswordCorrect) {
          print('Password is correct');
        }

        return isPasswordCorrect;
      }
    } catch (e) {
      print('Error comparing password: $e');
    }

    return false;
  }

  // Method to hash password
  String hashPassword(String password) {
    final salt = '10';
    final codec = Utf8Codec();
    final key = codec.encode('$password$salt');
    final bytes = sha256.convert(key).bytes;
    final hashedPassword = base64Encode(bytes);

    return hashedPassword;
  }

  // Method for login
  Future<void> login() async {
    final form = formKey.currentState;
    if (form != null && form.validate()) {
      final String username = usernameController.text;
      final String password = passwordController.text;

      try {
        // Connect to the MongoDB database
        await LoginRepository.openConnection();

        // Compare entered password with stored password
        final isPasswordCorrect = await comparePassword(username, password);

        if (isPasswordCorrect) {
          // Log login activity
          await LoginRepository.logLogin(username, employeeId);
          // Navigate to main screen if login successful

          Navigator.push(context, MaterialPageRoute(builder: (context) {
            return MainScreen(
              employeeId: employeeId,
              // productId: productId,
            );
          }));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Login failed. Please try again.'),
          ));
          // แสดงข้อความบนคอนโซลเมื่อรหัสผ่านไม่ถูกต้อง
          print('Login failed: Incorrect password');
        }
      } catch (e) {
        // Handle any errors that occur during the process
        print('Error: $e');
      }
    }
  }

  Future<void> logout() async {
    try {
      await LoginRepository.openConnection();
      // ดึงชื่อผู้ใช้จาก Provider
      // final username =
      //     Provider.of<EmployeeIdProvider>(context, listen: false).username;
      // await LoginRepository.logLogOut(username);
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return WelcomeScreen();
      }));
    } catch (e) {
      // Handle any errors that occur during the process
      print('Error: $e');
    } finally {
      // Close the database connection
      await LoginRepository.closeConnection();
    }
  }
}
