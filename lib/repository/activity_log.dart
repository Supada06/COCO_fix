import 'package:mongo_dart/mongo_dart.dart';
import '../dbHelper.dart/mongo_server.dart';
import '../model/productModel.dart';

class LoginRepository {
  static late Db _db;
  static late DbCollection activitylogsCollection;

  // ฟังก์ชันสำหรับเปิดการเชื่อมต่อฐานข้อมูล
  static Future<void> openConnection() async {
    _db = await Db.create(MONGO_CONN_URL);
    await _db.open();

    // สร้างคอลเลคชันถ้ายังไม่มีอยู่
    await _createCollectionIfNotExists('activitylog');

    activitylogsCollection = _db.collection('activitylog');
  }

  static Future<void> closeConnection() async {
    await _db.close();
  }

  // ฟังก์ชันสำหรับสร้างคอลเลคชันถ้ายังไม่มีอยู่
  static Future<void> _createCollectionIfNotExists(
      String collectionName) async {
    final collectionNames = await _db.getCollectionNames();
    if (!collectionNames.contains(collectionName)) {
      await _db.createCollection(collectionName);
    }
  }

  // ฟังก์ชันสำหรับบันทึกกิจกรรมการเข้าสู่ระบบ
  static Future<int> logLogin(String username, int employeeId) async {
    try {
      final currentUtcDate = DateTime.now(); // ได้เวลาปัจจุบัน
      final currentDate = currentUtcDate
          .add(Duration(hours: 7)); // ปรับเวลาเป็นเวลาในประเทศไทย (UTC+7)

      final loginData = {
        'Activity_Timestamp': currentDate, // เวลากิจกรรม
        'Activity_Type': 'login', // ประเภทกิจกรรม
        'Employee_ID': employeeId // รหัสพนักงาน
      };
      // สร้าง TTL Index
      await _createTTLIndex(
          'activitylog', 'Activity_Timestamp', Duration(days: 7));

      await activitylogsCollection.insert(
          loginData); // Insert the same log entry to activitys collection
      print('Inserted: $loginData');

      return employeeId; // Return employeeId
    } catch (e) {
      print('Error logging login: $e');
      return 0; // Return 0 if error
    }
  }

  // ฟังก์ชันสำหรับบันทึกกิจกรรมการเข้าสู่ระบบ
  static Future<int> logLogout(int employeeId) async {
    try {
      final currentUtcDate = DateTime.now(); // ได้เวลาปัจจุบัน
      final currentDate = currentUtcDate
          .add(Duration(hours: 7)); // ปรับเวลาเป็นเวลาในประเทศไทย (UTC+7)

      final logoutData = {
        'Activity_Timestamp': currentDate, // เวลากิจกรรม
        'Activity_Type': 'log out', // ประเภทกิจกรรม
        'Employee_ID': employeeId // รหัสพนักงาน
      };

      await activitylogsCollection.insert(
          logoutData); // Insert the same log entry to activitys collection
      print('Inserted: $logoutData');

      return employeeId; // Return employeeId
    } catch (e) {
      print('Error logging login: $e');
      return 0; // Return 0 if error
    }
  }

  // ฟังก์ชันสำหรับสร้าง TTL Index
  static Future<void> _createTTLIndex(
      String collectionName, String fieldName, Duration duration) async {
    final collection = _db.collection(collectionName);
    await collection.createIndex(
      keys: {fieldName: 1},
      // options: {
      //   'expireAfterSeconds': duration.inSeconds,
      // }
    );
  }
}

class ProductRepository {
  // ฟังก์ชันสำหรับดึงข้อมูลสินค้าและกรองสินค้าที่ไม่ต้องการแสดงผล
  Future<List<ProductModel>> getFilteredProducts() async {
    // ดึงข้อมูลสินค้าจากฐานข้อมูล (ตัวอย่าง)
    List<ProductModel> allProducts = await fetchAllProducts();

    // กรองสินค้าที่ไม่ต้องการแสดงผล
    return allProducts.where((product) {
      return product.countSell > 0 || product.remaining.isNotEmpty;
    }).toList();
  }

  Future<List<ProductModel>> fetchAllProducts() async {
    // ตัวอย่างการดึงข้อมูลสินค้า (ควรเชื่อมต่อฐานข้อมูลจริง)
    return [
      ProductModel(
        productId: 1,
        productName: 'ตัวอย่างสินค้า',
        price: 100.0,
        countSell: 10,
        expire: 0,
        remaining: '10',
      ),
    ];
  }
}
