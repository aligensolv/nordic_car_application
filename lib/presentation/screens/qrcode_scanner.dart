import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:vibration/vibration.dart';

import 'kilometers.dart';

class QrCodeScanner extends StatefulWidget {
  const QrCodeScanner({Key? key}) : super(key: key);

  @override
  State<QrCodeScanner> createState() => _QrCodeScannerState();
}

class _QrCodeScannerState extends State<QrCodeScanner> {
  bool qr = false;
  bool active = false;
  MobileScannerController mobileScannerController = MobileScannerController();

  @override
  Widget build(BuildContext context) {
    return MobileScanner(
        controller: mobileScannerController,
        allowDuplicates: false,
        onDetect: (barcode, args) async {
          if(barcode.rawValue != null){
            if((await Vibration.hasVibrator()) ?? false){
              await Vibration.vibrate(duration: 200);
            }

            final String raw = barcode.rawValue!;
            final Map data = jsonDecode(raw);
            Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => KilometerScreen(
                  selectedCarNumber: data['boardNumber'],
                  selectedPrivateNumber: data['privateNumber'],
                  carId: data['_id'],
                ))
            );
          }else{
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('could not parse qrcode'))
            );
          }
        }
    );
  }
}