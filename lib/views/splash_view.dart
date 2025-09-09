import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rebuy_app/views/login_view.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Get.offAll(() => LoginScreen());
    });

    return Scaffold(
      backgroundColor: Color(0xFFFA578D),
      body: Center(child: Image.asset('logo.png')),
    );
  }
}
