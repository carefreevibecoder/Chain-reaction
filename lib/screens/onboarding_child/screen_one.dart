import 'package:chain_reaction/app_state/onboarding_state.dart';
import 'package:chain_reaction/constants/app_colors.dart';
import 'package:chain_reaction/reuseable/icon_text_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ScreenOne extends StatelessWidget {
  const ScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardingState>(
      builder: (context, oboarding, widget) {
        return GestureDetector(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset("images/screen-one-indicator.png"),
                Center(child: Image.asset("images/momentum.png")),
                SizedBox(height: 40),
                Text(
                  "Don't break",
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.w800,
                    fontSize: 25,
                  ),
                ),

                Text(
                  "the chain.",
                  style: GoogleFonts.plusJakartaSans(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w800,
                    fontSize: 25,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Consistency is your only requirement. Mark your habit complete every day to keep the reaction alive.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textColor),
                ),
                SizedBox(height: 20),
                IconTextButton(
                  onTap: () => oboarding.updateCurrentIndex(1),
                  borderRadius: 20,
                  iconData: Icons.arrow_forward,
                  text: "Next",
                  color: AppColors.neutralColor,
                  padding: 20,
                  backgroundColor: AppColors.primaryColor,
                  size: 20,
                ),
                TextButton(
                  onPressed: () => oboarding.updateCurrentIndex(2),
                  child: Text(
                    "Skip for now",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
