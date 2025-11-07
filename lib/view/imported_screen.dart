// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:intl/intl.dart';
// import '../repository/import_repository.dart';
// import '../model/import_model.dart';
// import 'main_screen.dart'; // เรียกใช้ ImportModel

// class ImportedScreen extends ConsumerStatefulWidget {
//   final int employeeId;
//   const ImportedScreen({Key? key, required this.employeeId}) : super(key: key);

//   @override
//   ConsumerState<ImportedScreen> createState() => _ImportedProductsState();
// }

// class _ImportedProductsState extends ConsumerState<ImportedScreen> {
//   late StockCountRepository stockCountRepo;
//   var stockData = <ImportModel>[];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     stockCountRepo = ref.read(countProvider);
//     fetchStockData();
//   }

//   void fetchStockData() async {
//     setState(() {
//       isLoading = true;
//     });

//     try {
//       final latestImportData = await StockCountRepository.getLatestImportData();
//       setState(() {
//         stockData = latestImportData;
//         isLoading = false;
//       });
//     } catch (e) {
//       print('Error fetching latest import data: $e');
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final dateFormat = DateFormat('yyyy-MM-dd ');
//     final currentDate = DateTime.now();

//     return Scaffold(
//       backgroundColor: Color(0xFFDCDBDB),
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
//         systemOverlayStyle: SystemUiOverlayStyle.light,
//         elevation: 1.0,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Stack(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//                     child: SizedBox(
//                       width: double.infinity,
//                       height: 50,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           disabledBackgroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10.5),
//                           ),
//                           elevation: 5.00,
//                           shadowColor: Colors.white60,
//                         ),
//                         onPressed: null,
//                         child: Row(
//                           children: [
//                             Icon(
//                               Icons.calendar_month_outlined,
//                               color: Color(0xFF110101),
//                               size: 33,
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 20),
//                               child: Text(
//                                 'วันที่ ${dateFormat.format(currentDate)}',
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   color: Color(0xFF110101),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 40),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           'รายการสินค้า',
//                           style: GoogleFonts.notoSansThai(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w500,
//                             color: Color(0xFF202020),
//                           ),
//                         ),
//                         Text(
//                           'จำนวน',
//                           style: GoogleFonts.notoSansThai(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w500,
//                             color: Color(0xFF202020),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   isLoading
//                       ? _buildLoadingWidget()
//                       : Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 30),
//                           child: Container(
//                             height: MediaQuery.of(context).size.height -
//                                 340, // ปรับความสูงของ Container ตามความเหมาะสม
//                             child: ListView.builder(
//                               scrollDirection: Axis.vertical,
//                               itemCount: stockData.length,
//                               itemBuilder: (context, index) {
//                                 final product = stockData[index];
//                                 return Card(
//                                   color: Color(0xFFF2FFDB),
//                                   elevation: 3.0,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(15.0),
//                                   ),
//                                   child: Padding(
//                                     padding: EdgeInsets.all(20.0),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Expanded(
//                                           child: FutureBuilder<String?>(
//                                             future: StockCountRepository
//                                                 .getProductNameById(
//                                                     product.Product_ID),
//                                             builder: (context, snapshot) {
//                                               if (snapshot.connectionState ==
//                                                   ConnectionState.waiting) {
//                                                 return Text(
//                                                   'Loading...',
//                                                   style:
//                                                       TextStyle(fontSize: 18.0),
//                                                 );
//                                               } else {
//                                                 if (snapshot.hasError) {
//                                                   return Text(
//                                                     'Error: ${snapshot.error}',
//                                                     style: TextStyle(
//                                                         fontSize: 20.0),
//                                                   );
//                                                 } else {
//                                                   final productName =
//                                                       snapshot.data ??
//                                                           'Unknown';
//                                                   return Text(
//                                                     '${product.Product_ID}. $productName',
//                                                     style: GoogleFonts
//                                                         .notoSansThai(
//                                                       fontSize: 20,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       color: Color(0xFF362706),
//                                                     ),
//                                                   );
//                                                 }
//                                               }
//                                             },
//                                           ),
//                                         ),
//                                         SizedBox(width: 10.0),
//                                         Text(
//                                           '${product.Count}',
//                                           style: GoogleFonts.notoSansThai(
//                                             fontSize: 20,
//                                             fontWeight: FontWeight.w500,
//                                             color: Color(0xFF362706),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: BottomAppBar(
//         height: 105,
//         color: Colors.white,
//         child: Container(
//           width: double.infinity,
//           padding: EdgeInsets.symmetric(horizontal: 20),
//           child: Column(
//             children: [
//               SizedBox(height: 20),
//               SizedBox(
//                 width: 280,
//                 height: 50,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10.0),
//                       ),
//                       backgroundColor: Color(0xFF4E6C50)),
//                   onPressed: () async {
//                     bool confirmed = await showDialog(
//                       context: context,
//                       builder: (BuildContext context) {
//                         return AlertDialog(
//                           title: Text(
//                             'ยืนยันการบันทึก',
//                             style: GoogleFonts.notoSansThai(
//                               fontSize: 20,
//                               fontWeight: FontWeight.w500,
//                               color: Color(0xFF362706),
//                             ),
//                           ),
//                           content: Text(
//                             'คุณแน่ใจหรือไม่ว่าต้องการบันทึกข้อมูลล่าสุด?',
//                             style: GoogleFonts.notoSansThai(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w500,
//                               color: Color(0xFF362706),
//                             ),
//                           ),
//                           actions: <Widget>[
//                             TextButton(
//                               onPressed: () {
//                                 Navigator.of(context).pop(true); // ยืนยัน
//                               },
//                               child: Text(
//                                 'ใช่',
//                                 style: GoogleFonts.notoSansThai(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.w500,
//                                   color: Color(0xFF362706),
//                                 ),
//                               ),
//                             ),
//                             TextButton(
//                               onPressed: () {
//                                 Navigator.of(context).pop(false); // ยกเลิก
//                               },
//                               child: Text(
//                                 'ยกเลิก',
//                                 style: GoogleFonts.notoSansThai(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.w500,
//                                   color: Color(0xFF362706),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         );
//                       },
//                     );

//                     if (confirmed == true) {
//                       // final repository = ref.read(countProvider);
//                       // await StockCountRepository.updateLatestImportData();
//                       // แสดง Snackbar หรือส่วนที่เหมาะสมสำหรับแสดงข้อความบันทึกสำเร็จ
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Text(
//                             'บันทึกข้อมูลล่าสุดสำเร็จแล้ว',
//                             style: GoogleFonts.notoSansThai(
//                               fontSize: 15,
//                               fontWeight: FontWeight.w500,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       );
//                       // Navigator.popUntil(
//                       //     context, ModalRoute.withName('/MainScreen'));
//                     }
//                   },
//                   child: Text(
//                     'บันทึกข้อมูล',
//                     style: GoogleFonts.notoSansThai(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// Widget _buildLoadingWidget() {
//   return CircularProgressIndicator(
//     color: Color(0xFF4E6C50),
//   ); // สร้างตัวแสดงโหลดด้วย CircularProgressIndicator
// }
