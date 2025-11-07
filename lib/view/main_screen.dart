import 'package:coco_amphawa_store/view/check_stock_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../repository/activity_log.dart';
import '../widget/scanBar_widget.dart';
import 'import.dart';
import 'welcome_screen.dart';

class MainScreen extends ConsumerStatefulWidget {
  final int employeeId; // เพิ่มตัวแปร employeeId
  // final int productId; // เพิ่มตัวแปร employeeId

  const MainScreen({
    Key? key,
    required this.employeeId,
  }) : super(key: key);

  @override
  ConsumerState<MainScreen> createState() => _MainPageState();
}

class _MainPageState extends ConsumerState<MainScreen> {
  @override
  Widget build(BuildContext context) {
    // final employeeId = ref.read(employeeIdProvider).employeeId;

    return Scaffold(
      backgroundColor: Color(0xE9F7F6F1),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(children: [
                //boxเขียวบนสุด
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFF4E6C50),
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(60),
                        bottomRight: Radius.circular(60)),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF364937).withOpacity(0.2), // สีเงา
                        spreadRadius: 2, // ความกว้างของเงา
                        blurRadius: 5, // ความสม่ำเสมอของเงา
                        offset: Offset(0, 3), // ตำแหน่งของเงา (X, Y)
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10, right: 25),
                      child: IconButton(
                          onPressed: () async {
                            // เรียกใช้งานฟังก์ชัน logLogout และส่งชื่อผู้ใช้งานที่เข้าสู่ระบบมาด้วย

                            await LoginRepository.logLogout(widget.employeeId);
                            // ทำการ logout ออกจากระบบหรือเปลี่ยนไปหน้าจออื่น
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return WelcomeScreen();
                            }));
                          },
                          icon: const Icon(
                            Icons.power_settings_new_rounded,
                            color: Color(0xFFE9E5D6),
                            size: 30,
                          )),
                    )
                  ],
                ),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  SizedBox(height: 150),
                  Text(
                    'COCO STORE',
                    style: GoogleFonts.balooThambi2(
                      fontSize: 35,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFE9E5D6),
                    ),
                  ),
                ]),
              ]),
              //ปุ่มเมนูทั้ง4
              Wrap(children: [
                //1
                SizedBox(
                  height: 230,
                  child: Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 20, left: 20),
                        child: Container(
                          width: 150,
                          height: 200,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.5),
                              ),
                              backgroundColor: Colors.white,
                              elevation: 5.00,
                              shadowColor: Color(0xFF8B8B8B),
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 30.0),
                                  child: Stack(
                                    alignment: Alignment.topCenter,
                                    children: [
                                      Container(
                                        width: 100,
                                        height: 100,
                                        decoration: BoxDecoration(
                                            color: Color.fromARGB(
                                                255, 218, 201, 171),
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10))),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsets.only(top: 120.0),
                                            child: Align(
                                              alignment: Alignment.center,
                                              child: Text(
                                                'ตรวจนับสินค้า',
                                                style: GoogleFonts.notoSansThai(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500,
                                                  color: Color(0xFF362706),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Icon(
                                          Icons.note_alt_outlined,
                                          size: 80,
                                          color: Color(0xFF362706),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) {
                                return CheckStockedScreen(
                                  employeeId: widget.employeeId,
                                  // productId: widget.productId,
                                );
                                // CheckStockedScreen(
                                //   employeeId: widget.employeeId,
                                // );
                              }));
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                //2
                SizedBox(
                  height: 230,
                  child: Stack(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 20, left: 20, right: 20),
                        child: Container(
                          width: 150,
                          height: 200,
                          // padding: EdgeInsets.only(left: 10, right: 10, top: 30.5),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.5),
                              ),
                              backgroundColor: Colors.white,
                              elevation: 5.00,
                              shadowColor: const Color.fromARGB(
                                255,
                                139,
                                139,
                                139,
                              ),
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 30.0),
                                  child: Stack(
                                    alignment: Alignment.topCenter,
                                    children: [
                                      Container(
                                        width: 100,
                                        height: 100,
                                        decoration: BoxDecoration(
                                            color: Color(0xFFACB992),
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10))),
                                      ),
                                      Padding(
                                          padding: const EdgeInsets.all(15.0),
                                          child: Image.asset('image/icon2.png',
                                              fit: BoxFit.cover,
                                              width: 65.0)), //save_alt_rounded
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(top: 120.0),
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: Text(
                                            'สินค้าเข้า',
                                            style: GoogleFonts.notoSansThai(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xFF362706),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) {
                                return ImportStockedScreen(
                                  employeeId: widget.employeeId,
                                  // productId: widget.productId,
                                );
                              }));
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // //2
                // SizedBox(
                //   height: 230,
                //   child: Stack(
                //     children: [
                //       Padding(
                //         padding:
                //             const EdgeInsets.only(top: 20, left: 20, right: 20),
                //         child: Container(
                //           width: 150,
                //           height: 200,
                //           // padding: EdgeInsets.only(left: 10, right: 10, top: 30.5),
                //           child: ElevatedButton(
                //             style: ElevatedButton.styleFrom(
                //               shape: RoundedRectangleBorder(
                //                 borderRadius: BorderRadius.circular(10.5),
                //               ),
                //               backgroundColor: Colors.white,
                //               elevation: 5.00,
                //               shadowColor: const Color.fromARGB(
                //                 255,
                //                 139,
                //                 139,
                //                 139,
                //               ),
                //             ),
                //             child: Column(
                //               children: [
                //                 Padding(
                //                   padding: const EdgeInsets.only(top: 30.0),
                //                   child: Stack(
                //                     alignment: Alignment.topCenter,
                //                     children: [
                //                       Container(
                //                         width: 100,
                //                         height: 100,
                //                         decoration: BoxDecoration(
                //                             color: Color(0xFFACB992),
                //                             borderRadius: BorderRadius.all(
                //                                 Radius.circular(10))),
                //                       ),
                //                       Padding(
                //                           padding: const EdgeInsets.all(15.0),
                //                           child: Image.asset('image/icon2.png',
                //                               fit: BoxFit.cover,
                //                               width: 65.0)), //save_alt_rounded
                //                       Padding(
                //                         padding:
                //                             const EdgeInsets.only(top: 120.0),
                //                         child: Align(
                //                           alignment: Alignment.center,
                //                           child: Text(
                //                             'สินค้าเข้า',
                //                             style: GoogleFonts.notoSansThai(
                //                               fontSize: 15,
                //                               fontWeight: FontWeight.w500,
                //                               color: Color(0xFF362706),
                //                             ),
                //                           ),
                //                         ),
                //                       ),
                //                     ],
                //                   ),
                //                 ),
                //               ],
                //             ),
                //             onPressed: () {
                //               // Navigator.push(context,
                //               //     MaterialPageRoute(builder: (context) {
                //               //   return
                //               //   DateEXP(
                //               //     employeeId: widget.employeeId,
                //               //   );
                //               // }));
                //             },
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
              ]),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        color: Color(0xFF4E6C50),
        child: SizedBox(
          height: 80,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(
          width: 110.0,
          height: 100.0,
          child: FloatingActionButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return ScanBarcodeWidget(
                  employeeId: widget.employeeId,
                  // productId: widget.productId,
                );
              }));
            },
            backgroundColor: Color(0xFFACB992),
            foregroundColor: Color(0xFF2E1919),
            elevation: 5.0,
            shape: CircleBorder(),
            child: Icon(
              Icons.fit_screen_outlined,
              size: 50.0,
            ),
          ),
        ),
      ), // ตำแหน่งของปุ่มกลาง
    );
  }
}
