import '../dbHelper.dart/mongo_server.dart';
import 'package:mongo_dart/mongo_dart.dart';

class EmployeeMongoDatabase {
  // static var db, userCollection;
  // static connect() async {
  //   db = await Db.create(MONGO_CONN_URL);
  //   await db.open();
  //   inspect(db);
  //   userCollection = db.collection(USER_COLLECTION);

  //   print(await userCollection.find());
  //   //  const port = 3344;
  //   //  final serv = Serv();
  // }
  static late Db _db;
  static late DbCollection userCollection;

  static Future<void> openConnection() async {
    _db = await Db.create(MONGO_CONN_URL);
    await _db.open();
    userCollection = _db.collection('employees');
  }

  static Future<void> closeConnection() async {
    await _db.close();
  }

  static Future<List<Map<String, dynamic>>> getData() async {
    try {
      final arrData = await userCollection.find().toList();
      print('Data from the database: $arrData');
      return arrData;
    } catch (e) {
      print('Error getting data from the database: $e');
      return [];
    }
  }
}
