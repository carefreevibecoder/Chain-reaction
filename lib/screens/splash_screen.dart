import 'package:chain_reaction/constants/app_colors.dart';
import 'package:chain_reaction/constants/routes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void _pushToLoginScreen() async {
    await Future.delayed(Duration(seconds: 10));
    if (mounted) {
      Navigator.popAndPushNamed(context, Routes.loginScreen);
    }
  }

  @override
  void initState() {
    super.initState();
    _pushToLoginScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Image.asset('images/chain-reaction-logo.png')),
          SizedBox(height: 20),
          Text(
            "Chain Reaction",
            style: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w700),
          ),
          Text(
            "START THE MOMENTUM",
            style: TextStyle(color: AppColors.textColor),
          ),
          SizedBox(height: 30),
          LoadingAnimationWidget.waveDots(
            color: AppColors.primaryColor,
            size: 25,
          ),
        ],
      ),
    );
  }
}
