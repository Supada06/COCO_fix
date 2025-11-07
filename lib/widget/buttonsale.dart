//  //3
//                 SizedBox(
//                   height: 230,
//                   child: Padding(
//                     padding: const EdgeInsets.only(top: 20, left: 20),
//                     child: Stack(
//                       children: [
//                         Container(
//                           width: 150,
//                           height: 200,
//                           // padding: EdgeInsets.only(left: 10, right: 10, top: 30.5),
//                           child: ElevatedButton(
//                             style: ElevatedButton.styleFrom(
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10.5),
//                               ),
//                               backgroundColor: Colors.white,
//                               elevation: 5.00,
//                               shadowColor: const Color.fromARGB(
//                                 255,
//                                 139,
//                                 139,
//                                 139,
//                               ),
//                             ),
//                             child: Column(
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 30.0),
//                                   child: Stack(
//                                     alignment: Alignment.topCenter,
//                                     children: [
//                                       Container(
//                                         width: 100,
//                                         height: 100,
//                                         decoration: BoxDecoration(
//                                             color: Color.fromARGB(
//                                                 255, 133, 99, 89),
//                                             borderRadius: BorderRadius.all(
//                                                 Radius.circular(10))),
//                                       ),
//                                       Padding(
//                                         padding: const EdgeInsets.all(15.5),
//                                         child: Icon(
//                                           Icons.point_of_sale,
//                                           size: 65.5,
//                                           color: Color.fromARGB(
//                                               255, 253, 237, 206),
//                                         ),
//                                       ),
//                                       Padding(
//                                         padding: const EdgeInsets.only(
//                                           top: 120.0,
//                                         ),
//                                         child: Align(
//                                           alignment: Alignment.center,
//                                           child: Text(
//                                             'การขาย',
//                                             style: GoogleFonts.notoSansThai(
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.w500,
//                                               color: Color(0xFF362706),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             onPressed: () {
//                               Navigator.push(context,
//                                   MaterialPageRoute(builder: (context) {
//                                 return SalerScreen();
//                               }));
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),