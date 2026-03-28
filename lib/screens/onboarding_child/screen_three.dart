import 'package:chain_reaction/constants/app_colors.dart';
import 'package:chain_reaction/constants/routes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:chain_reaction/reuseable/icon_text_button.dart';

class ScreenThree extends StatelessWidget {
  const ScreenThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(20),
      child: Column(
        children: [
          Center(child: Image.asset("images/screen-three-indicator.png")),
          Center(child: Image.asset("images/kinectic-flow.png")),
          SizedBox(height: 20),
          Text(
            "Track Your",
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.w800,
              fontSize: 25,
            ),
          ),
          Text(
            "Momentum",
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.w800,
              fontSize: 25,
              color: AppColors.primaryColor,
            ),
          ),
          SizedBox(height: 20),
          Text(
            "Visualize your progress with energetic charts that react your consistency. Every habit is a link in your chain",
            style: TextStyle(color: AppColors.textColor),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),
          IconTextButton(
            onTap: () => Navigator.popAndPushNamed(
              context,
              Routes.profileAvatarSelectionScreen,
            ),
            borderRadius: 20,
            iconData: Icons.arrow_forward,
            text: "Get Started",
            color: AppColors.neutralColor,
            padding: 20,
            backgroundColor: AppColors.primaryColor,
            size: 20,
          ),
        ],
      ),
    );
  }
}
