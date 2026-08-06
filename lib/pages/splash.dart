// ignore_for_file: use_build_context_synchronously


import 'package:fashion/pages/home.dart';
import 'package:fashion/widgets/logo_splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  // ignore: must_call_super
  void initState() {
    Future.delayed(
      Duration(seconds:3) ,(){Navigator.pushReplacement(context, MaterialPageRoute(builder: ((context) => Home())));});
   
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: SvgPicture.asset('assets/logo/logo.svg', width: 188)),
          SizedBox(height: 10),
          // Center(child: SvgPicture.asset('assets/logo/line.svg',width: 188,)),
          Positioned(
            top: 500,
            left: 120,
            child: SplashSvg(
              width: 189,
              height: 16,
              assetPath: 'assets/logo/line.svg',
              // width: 50,
              // height: 100,
            ),
          ),
        ],
      ),
    );
  }
}
