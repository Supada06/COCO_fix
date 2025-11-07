// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class RadioButtonWidget extends StatefulWidget {
//   int? selectedValue1;
//   int? selectedValue2; // ใช้ late ใน selectedValue2

//   RadioButtonWidget({
//     Key? key,
//     required this.selectedValue1,
//     required this.selectedValue2,
//   }) : super(key: key);

//   @override
//   State<RadioButtonWidget> createState() => _RadioButtonWidgetState();
// }

// class _RadioButtonWidgetState extends State<RadioButtonWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20.0),
//       child: StatefulBuilder(
//         builder: (BuildContext context, StateSetter setState) {
//           return Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Wrap(
//                         children: [
//                           Icon(
//                             Icons.monetization_on_rounded,
//                             size: 30,
//                           ),
//                           Padding(
//                             padding: EdgeInsets.only(left: 20),
//                             child: Text(
//                               'เงินสด',
//                               style: GoogleFonts.notoSansThai(
//                                 fontSize: 20, //ปรับขนาดตรงนี้
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           Radio(
//                             value: 1,
//                             groupValue: widget.selectedValue2,
//                             activeColor: const Color(0xFF4E6C50),
//                             onChanged: (value) {
//                               setState(() {
//                                 widget.selectedValue2 = value;
//                                 if (widget.selectedValue1 != null) {
//                                   widget.selectedValue1 =
//                                       null; // ยกเลิกการเลือกของรายการโอนจ่าย
//                                 }
//                               });
//                             },
//                           ),
//                         ],
//                       ),
//                     ]
//                     //assured_workload_rounded,
//                     ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20, top: 20),
//                 child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Wrap(
//                         children: [
//                           Icon(
//                             Icons.account_balance_rounded,
//                             size: 30,
//                           ),
//                           Padding(
//                             padding: EdgeInsets.only(left: 20),
//                             child: Text(
//                               'โอนจ่าย',
//                               style: GoogleFonts.notoSansThai(
//                                 fontSize: 20, //ปรับขนาดตรงนี้
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           Radio(
//                             value: 1,
//                             groupValue: widget.selectedValue1,
//                             activeColor: const Color(0xFF4E6C50),
//                             onChanged: (value) {
//                               setState(() {
//                                 widget.selectedValue1 = value;
//                                 if (widget.selectedValue2 != null) {
//                                   widget.selectedValue2 =
//                                       null; // ยกเลิกการเลือกของรายการเงินสด
//                                 }
//                               });
//                             },
//                           ),
//                         ],
//                       ),
//                     ]
//                     //assured_workload_rounded,
//                     ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
