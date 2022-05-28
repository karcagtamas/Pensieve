import 'package:flutter/material.dart';

class QRCode extends StatelessWidget {
  const QRCode({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: 180,
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
        ),
      ),
      child: const Center(
        child: Text('QR Code'),
      ),
    );
  }
}
