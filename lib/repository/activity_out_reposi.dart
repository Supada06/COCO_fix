import 'package:mongo_dart/mongo_dart.dart';
import '../dbHelper.dart/mongo_server.dart';
import '../model/activity_log_model.dart';

class LogOutRepository {
  static Future<void> logLogout(String? loggedInUsername) async {
    try {
      if (loggedInUsername != null) {
        print("log" + loggedInUsername);
        final db = await Db.create(MONGO_CONN_URL);
        await db.open();

        final userCollection = db.collection('employees');
        final user =
            await userCollection.findOne({'Username': loggedInUsername});

        if (user != null) {
          final loggedInUserId = user['Employee_ID'];

          // ส่งค่าไอดีผู้ใช้ออกมาแล้วทำการบันทึกลงในฐานข้อมูล activitylogs
          if (loggedInUserId != null) {
            final logoutTime = DateTime.now();
            final logoutData = ActivityLogModel(
              Activity_Timestamp: logoutTime,
              Activity_Type: 'logout',
              Employee_ID: loggedInUserId,
            );

            await db.collection('activitylogs').insert(logoutData.toJson());
          }
        }

        await db.close();
      }
    } catch (e) {
      print('Error logging logout: $e');
    }
  }
}
