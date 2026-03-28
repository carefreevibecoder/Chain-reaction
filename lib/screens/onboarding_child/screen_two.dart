import 'package:chain_reaction/app_state/onboarding_state.dart';
import 'package:chain_reaction/constants/app_colors.dart';
import 'package:chain_reaction/reuseable/icon_text_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ScreenTwo extends StatelessWidget {
  const ScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardingState>(
      builder: (context, onboarding, child) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(child: Image.asset("images/screen-two-indicator.png")),
              SizedBox(height: 20),
              Center(child: Image.asset("images/chart.png")),
              Center(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 55),
                  decoration: BoxDecoration(
                    color: Color(0xFF6E9FFF),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  padding: EdgeInsets.all(10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, size: 15, color: AppColors.primaryColor),
                      SizedBox(width: 10),
                      Text(
                        "START YOUR MOMENTUM",
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              Text(
                "Build Better",
                style: GoogleFonts.plusJakartaSans(
                  fontWeight: FontWeight.w800,
                  fontSize: 25,
                ),
              ),
              Text(
                "Habits",
                style: GoogleFonts.plusJakartaSans(
                  fontWeight: FontWeight.w800,
                  fontSize: 25,
                  color: AppColors.primaryColor,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Experience the Kinetic Flow. Track your progress with high-energy streaks and editorial grade data visualization.",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textColor),
              ),
              SizedBox(height: 20),
              IconTextButton(
                onTap: () => onboarding.updateCurrentIndex(2),
                borderRadius: 20,
                iconData: Icons.arrow_forward,
                text: "Next",
                color: AppColors.neutralColor,
                padding: 20,
                backgroundColor: AppColors.primaryColor,
                size: 20,
              ),
            ],
          ),
        );
      },
    );
  }
}
