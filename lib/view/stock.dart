// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:intl/intl.dart';

// import '../repository/import_repository.dart';
// import 'main_screen.dart';

// class ImportScreen extends ConsumerStatefulWidget {
//   final int employeeId;
//   const ImportScreen({Key? key, required this.employeeId}) : super(key: key);

//   @override
//   _ImportScreenState createState() => _ImportScreenState();
// }

// class _ImportScreenState extends ConsumerState<ImportScreen> {
//   final dateFormat = DateFormat('yyyy-MM-dd ');
//   final currentDate = DateTime.now();
//   final TextEditingController _quantityController = TextEditingController();

//   @override
//   void dispose() {
//     _quantityController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         toolbarHeight: 80,
//         title: Text(
//           'ตรวจนับสินค้าเข้า',
//           style: GoogleFonts.notoSansThai(
//             color: Color(0xFF202020),
//             fontSize: 20,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_rounded, size: 30),
//           tooltip: 'Back to StartPage',
//           color: Color(0xFF110101),
//           onPressed: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) {
//               return MainScreen(
//                 employeeId: widget.employeeId,
//               );
//             }));
//           },
//         ),
//         elevation: 1.0,
//       ),
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10.5),
//                   ),
//                 ),
//                 onPressed: null,
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.calendar_month_outlined,
//                       color: Color(0xFF110101),
//                       size: 33,
//                     ),
//                     SizedBox(width: 20),
//                     Text(
//                       'วันที่ ${dateFormat.format(currentDate)}',
//                       style: TextStyle(
//                         fontSize: 18,
//                         color: Color(0xFF110101),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 20),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'รายการสินค้า',
//                     style: GoogleFonts.notoSansThai(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xFF202020),
//                     ),
//                   ),
//                   Text(
//                     'จำนวน',
//                     style: GoogleFonts.notoSansThai(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xFF202020),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: Consumer(
//                 builder: (context, watch, _) {
//                   final importCountRepo = ref.read(countProvider);
//                   return FutureBuilder<List<Map<String, dynamic>>>(
//                     future: _fetchImportData(),
//                     builder: (context, snapshot) {
//                       if (snapshot.connectionState == ConnectionState.waiting) {
//                         return Center(
//                           child: CircularProgressIndicator(),
//                         );
//                       } else if (snapshot.hasError) {
//                         return Center(
//                           child: Text('เกิดข้อผิดพลาด: ${snapshot.error}'),
//                         );
//                       } else if (!snapshot.hasData || snapshot.data == null) {
//                         return Center(
//                           child: Text('ไม่พบข้อมูล'),
//                         );
//                       } else {
//                         final importData = snapshot.data;
//                         return ListView.builder(
//                           itemCount: importData?.length,
//                           itemBuilder: (context, index) {
//                             final item = importData?[index];
//                             // ตรวจสอบว่าฟิลด์ที่ต้องการใช้งานไม่เป็น null ก่อนที่จะใช้งาน
//                             final productName = item?['productName'] ?? '';
//                             final latestImportCount =
//                                 item?['latestImportCount'] ?? 0;

//                             // เพิ่มเลขหน้าชื่อสินค้าเข้าไป
//                             final productNameWithNumber =
//                                 '${index + 1}. $productName';

//                             return Padding(
//                                 padding: const EdgeInsets.only(
//                                     left: 20, right: 20, top: 10),
//                                 child: Card(
//                                   color: Color(0xFFF2FFDB),
//                                   elevation: 3.0,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(15.0),
//                                   ),
//                                   child: Padding(
//                                     padding: EdgeInsets.all(20.0),
//                                     child: Column(
//                                       children: [
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text(
//                                               productNameWithNumber,
//                                               style: GoogleFonts.notoSansThai(
//                                                 fontSize: 18,
//                                                 fontWeight: FontWeight.w500,
//                                                 color: Color(0xFF202020),
//                                               ),
//                                             ),
//                                             Row(
//                                               children: [
//                                                 Text(
//                                                   '$latestImportCount',
//                                                   style:
//                                                       GoogleFonts.notoSansThai(
//                                                     fontSize: 18,
//                                                     fontWeight: FontWeight.w500,
//                                                     color: Color(0xFF202020),
//                                                   ),
//                                                 ),
//                                                 SizedBox(width: 10),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                         Padding(
//                                           padding: const EdgeInsets.all(8.0),
//                                           child: Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.end,
//                                             children: [
//                                               ElevatedButton(
//                                                 onPressed: () {
//                                                   _showQuantityDialog(context,
//                                                       latestImportCount);
//                                                 },
//                                                 child: Text('แก้ไข'),
//                                                 style: ElevatedButton.styleFrom(
//                                                     primary: Color(0xFFFFD0D0),
//                                                     textStyle: GoogleFonts
//                                                         .notoSansThai(
//                                                       fontSize: 15,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       color: Color.fromARGB(
//                                                           255, 26, 26, 25),
//                                                     )),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ));
//                           },
//                         );
//                       }
//                     },
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<List<Map<String, dynamic>>> _fetchImportData() async {
//     await ImportCountRepository
//         .openConnection(); // เปิดการเชื่อมต่อกับฐานข้อมูล
//     final importData =
//         await ImportCountRepository.compareLatestProductImports();
//     await ImportCountRepository.closeConnection(); // ปิดการเชื่อมต่อ
//     return importData;
//   }

//   void _showQuantityDialog(BuildContext context, int latestImportCount) {
//     showDialog(
//         context: context,
//         builder: (BuildContext context) {
//           return AlertDialog(
//             title: Text(
//               'แก้ไขจำนวนสินค้า',
//               style: GoogleFonts.notoSansThai(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w500,
//                 color: Color(0xFF362706),
//               ),
//             ),
//             content: TextFormField(
//               controller: _quantityController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(
//                 labelText: 'จำนวน',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             actions: <Widget>[
//               TextButton(
//                 onPressed: () {
//                   Navigator.of(context).pop(); // ปิดหน้าต่าง Dialog
//                 },
//                 child: Text(
//                   'ยกเลิก',
//                   style: GoogleFonts.notoSansThai(
//                     fontSize: 20,
//                     fontWeight: FontWeight.w500,
//                     color: Color(0xFF362706),
//                   ),
//                 ),
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   // อัปเดตจำนวนสินค้าและปิดหน้าต่าง Dialog
//                   _updateQuantity(context, latestImportCount);
//                 },
//                 child: Text('บันทึก'),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.orange,
//                   textStyle: TextStyle(
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ],
//           );
//         });
//   }

//   void _updateQuantity(BuildContext context, int latestImportCount) {
//     // ดึงค่าที่ป้อนเข้ามาจากช่องกรอกข้อมูล
//     final String inputText = _quantityController.text;
//     // ตรวจสอบว่าช่องกรอกข้อมูลว่างหรือไม่
//     if (inputText.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'โปรดป้อนค่าที่ต้องการแก้ไข',
//             style: GoogleFonts.notoSansThai(
//               fontSize: 15,
//               fontWeight: FontWeight.w500,
//               color: Colors.white,
//             ),
//           ),
//         ),
//       );
//       return; // ออกจากฟังก์ชัน
//     }
//     // แปลงข้อความที่ป้อนเป็นจำนวนเต็ม
//     final int newQuantity = int.tryParse(inputText) ?? 0;
//     // ตรวจสอบว่าค่าที่ป้อนมาเป็นจำนวนที่ถูกต้องหรือไม่
//     if (newQuantity <= 0) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'โปรดป้อนจำนวนที่มากกว่าศูนย์',
//             style: GoogleFonts.notoSansThai(
//               fontSize: 15,
//               fontWeight: FontWeight.w500,
//               color: Colors.white,
//             ),
//           ),
//         ),
//       );
//       return; // ออกจากฟังก์ชัน
//     }
//     // ดำเนินการอัปเดตจำนวนสินค้าและปิดหน้าต่าง Dialog
//     // ในที่นี้คุณต้องอัปเดตสถานะของข้อมูลของสินค้าในฐานข้อมูล
//     // ซึ่งจะขึ้นอยู่กับโครงสร้างของโปรแกรมของคุณ
//     // หลังจากนั้นคุณสามารถปิดหน้าต่าง Dialog ได้โดยการเรียก Navigator.pop(context)
//   }
// }
