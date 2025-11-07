import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../model/countProducts_model.dart';

class ButtonAddSaler extends StatefulWidget {
  final int maxProductCount;
  final int productId;
  final CountProducts
      countProducts; // เพิ่มตัวแปร countProducts เพื่อเข้าถึงข้อมูลจำนวนสินค้า
  const ButtonAddSaler({
    Key? key,
    required this.maxProductCount,
    required this.productId,
    required this.countProducts, // รับค่า countProducts ผ่านพารามิเตอร์
  }) : super(key: key);

  @override
  _ButtonAddSalerWidgetState createState() => _ButtonAddSalerWidgetState();
}

class _ButtonAddSalerWidgetState extends State<ButtonAddSaler> {
  int _count = 0;

  @override
  void initState() {
    super.initState();
    // กำหนดค่า _count เท่ากับจำนวนสินค้าที่เหลืออยู่จาก countProducts ที่รับเข้ามา
    _count = int.parse(widget.countProducts.remaining);
  }

  void _incrementCounter() async {
    if (_count < widget.maxProductCount) {
      setState(() {
        _count += 1;
      });
    } else {
      // แสดงข้อความแจ้งเตือนว่ามีสินค้าเพียงพอแล้ว
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('แจ้งเตือน'),
          content: Text(
              'ไม่สามารถเพิ่มจำนวนสินค้าได้ เนื่องจากมีสินค้าคงเหลือไม่เพียงพอ'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _decrementCounter() {
    if (_count > 0) {
      setState(() {
        _count += -1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 180,
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Stack(
              children: [
                Positioned(
                  height: 50,
                  right: 0,
                  top: 0,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(10),
                              topRight: Radius.circular(10))),
                    ),
                    onPressed: _incrementCounter,
                    child: Icon(
                      Icons.add,
                      color: Color(0xFF164F1A),
                    ),
                  ),
                ),
                Positioned(
                  height: 50,
                  left: 0,
                  top: 0,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(10),
                              topLeft: Radius.circular(10))),
                    ),
                    onPressed: _decrementCounter,
                    child: Icon(
                      Icons.remove,
                      color: Color(0xFF164F1A),
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    '$_count',
                    style: GoogleFonts.notoSansThai(
                      fontSize: 25,
                      fontWeight: FontWeight.w500, // ปรับขนาดตรงนี้
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
