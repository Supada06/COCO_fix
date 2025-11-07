// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import '../repository/products_repository.dart';
import '../widget/card.dart';
import 'main_screen.dart';

class CheckStockedScreen extends ConsumerStatefulWidget {
  final int employeeId; // เพิ่มตัวแปร employeeId
  // final int productId;

  const CheckStockedScreen({
    Key? key,
    required this.employeeId,
    // required this.productId
  }) : super(key: key);
  @override
  ConsumerState<CheckStockedScreen> createState() => _CheckStockedState();
}

class _CheckStockedState extends ConsumerState<CheckStockedScreen> {
  String quantity = ''; // เพิ่มตัวแปรสำหรับเก็บค่าจำนวนสินค้า
  final dateFormat = DateFormat('yyyy-MM-dd');
  final currentDate = DateTime.now();
  late ProductRepository productRepo; // ประกาศตัวแปร ProductRepository

  @override
  void initState() {
    super.initState();
    productRepo = ref.read(
        productProvider); // อ่าน Provider และกำหนดค่าให้กับตัวแปร productRepo ใน initState
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80, //ความสูงของappbar
        title: Text(
          'ตรวจนับสินค้าคงเหลือ',
          style: GoogleFonts.notoSansThai(
              color: Color(0xFF202020),
              fontSize: 20,
              fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 30),
          tooltip: 'Back to StartPage',
          color: Color(0xFF110101),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return MainScreen(
                employeeId: widget.employeeId,
                // productId: widget.productId,
              );
            }));
          },
        ),
        systemOverlayStyle: SystemUiOverlayStyle.light, //iconbattery phone
        elevation: 1.0,
      ),
      backgroundColor: Color(0xFFDCDBDB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        top: 20, bottom: 20, left: 20, right: 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          disabledBackgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.5),
                          ),
                          elevation: 5.00,
                          shadowColor: Colors.white60,
                        ),
                        onPressed: null,
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              color: Color(0xFF362706),
                              size: 35,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(
                                'วันที่ ${dateFormat.format(currentDate)}',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0xFF362706),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  FutureBuilder(
                      future: ProductRepository
                          .getData(), // เรียกใช้เมธอด static โดยตรง
                      builder: (context, AsyncSnapshot snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFF4E6C50),
                            ),
                          );
                        } else {
                          if (snapshot.hasData) {
                            return ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: snapshot.data.length,
                              itemExtent: 300,
                              itemBuilder: (context, index) {
                                return CustomCardWidget(
                                  data: snapshot.data[index],
                                  index: index,
                                  employeeId: widget.employeeId,
                                );
                              },
                            );
                          } else {
                            return Center(
                              child: Text("No data"),
                            );
                          }
                        }
                      })
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
