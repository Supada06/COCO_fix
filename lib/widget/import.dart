// // ignore_for_file: prefer_const_constructors

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:intl/date_symbol_data_file.dart';
// import 'package:intl/intl.dart';

// import '../repository/import_repository.dart';
// import '../repository/products_repository.dart';
// import '../view/main_screen.dart';
// import '../widget/data_import_widget.dart';
// import 'data.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   initializeDateFormatting('th', 'TH');
//   runApp(ImportedScreen());
// }

// class ImportedScreen extends ConsumerStatefulWidget {
//   const ImportedScreen({super.key});

//   @override
//   ConsumerState<ImportedScreen> createState() => _ImportedProductsState();
// }

// class _ImportedProductsState extends ConsumerState<ImportedScreen> {
//   // DateTime selectedDate = DateTime.now();
//   late ProductRepository productRepo; // ประกาศตัวแปร ProductRepository

//   @override
//   void initState() {
//     super.initState();
//     productRepo = ref.read(
//         productProvider); // อ่าน Provider และกำหนดค่าให้กับตัวแปร productRepo ใน initState
//   }

//   @override
//   Widget build(BuildContext context) {
//     final dateFormat = DateFormat('EE d.MMM.y ');
//     final currentDate = DateTime.now();
//     return Scaffold(
//         appBar: AppBar(
//           toolbarHeight: 80, //ความสูงของappbar
//           title: Text(
//             'ตรวจนับสินค้าเข้า',
//             style: GoogleFonts.notoSansThai(
//                 color: Color.fromARGB(255, 32, 32, 32),
//                 fontSize: 20,
//                 fontWeight: FontWeight.w500),
//           ),
//           backgroundColor: Colors.white,
//           centerTitle: true,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back_ios_rounded, size: 30),
//             tooltip: 'Back to StartPage',
//             color: Color.fromARGB(255, 17, 1, 1),
//             onPressed: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) {
//                 return MainScreen();
//               }));
//             },
//           ),
//           systemOverlayStyle: SystemUiOverlayStyle.light, //iconbattery phone
//           elevation: 1.0,
//         ),
//         backgroundColor: Color(0xFFDCDBDB),
//         body: SafeArea(
//             child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Stack(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(
//                         top: 20, bottom: 20, left: 20, right: 20),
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
//                               color: Color(0xFF362706),
//                               size: 35,
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 20),
//                               child: Text(
//                                 '${dateFormat.format(currentDate)}',
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   color: Color(0xFF362706),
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
//               Stack(
//                 children: [
//                   SizedBox(
//                     width: double.infinity,
//                     height: 60,
//                     child: Padding(
//                       padding: EdgeInsets.only(left: 20, right: 20),
//                       child: Container(
//                         decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius:
//                                 BorderRadius.all(Radius.circular(10))),
//                       ),
//                     ),
//                   ),
//                   Column(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(
//                             left: 50, top: 20, right: 50, bottom: 20),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'รายการสินค้า',
//                               style: GoogleFonts.notoSansThai(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w500,
//                                 color: Color(0xFF362706),
//                               ),
//                             ),
//                             Text(
//                               'จำนวน',
//                               style: GoogleFonts.notoSansThai(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w500,
//                                 color: Color(0xFF362706),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               FutureBuilder(
//                   future: ProductRepository.openConnection()
//                       .then((_) => ProductRepository.getData()),
//                   builder: (context, AsyncSnapshot snapshot) {
//                     if (snapshot.connectionState == ConnectionState.waiting) {
//                       return Center(
//                         child: CircularProgressIndicator(
//                           color: Color(0xFF4E6C50),
//                         ),
//                       );
//                     } else {
//                       if (snapshot.hasData) {
//                         var totalData = snapshot.data.length;
//                         print("total" + totalData.toString());
//                         return ListView.builder(
//                           physics: NeverScrollableScrollPhysics(),
//                           shrinkWrap: true,
//                           itemCount: snapshot.data.length,
//                           itemExtent: 80,
//                           itemBuilder: (context, index) {
//                             return DataImportWidget(
//                               data: snapshot.data[index],
//                               index: index,
//                             );
//                           },
//                         );
//                       } else {
//                         return Center(
//                           child: Text("No data"),
//                         );
//                       }
//                     }
//                   }),
//             ],
//           ),
//         )),
//         bottomNavigationBar: BottomAppBar(
//           height: 180,
//           color: Colors.white,
//           child: Container(
//             width: double.infinity,
//             padding: EdgeInsets.symmetric(horizontal: 20),
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(top: 30, left: 10),
//                       child: Text(
//                         'นำเข้าทั้งหมด',
//                         style: GoogleFonts.notoSansThai(
//                           fontSize: 23, //ปรับขนาดตรงนี้
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(top: 30, right: 10),
//                       child: Text(
//                         '3 รายการ',
//                         style: GoogleFonts.notoSansThai(
//                           fontSize: 25,
//                           fontWeight: FontWeight.w500, // ปรับขนาดตรงนี้
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(top: 20),
//                       child: SizedBox(
//                         width: 280,
//                         height: 50,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10.0),
//                             ),
//                             backgroundColor: Color(0xFF4E6C50),
//                           ),
//                           onPressed: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) {
//                               return MainScreen();
//                             }));
//                           },
//                           child: Text(
//                             'บันทึก',
//                             style: GoogleFonts.notoSansThai(
//                               fontSize: 22, // ปรับขนาดตรงนี้
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ));
//   }
// }
