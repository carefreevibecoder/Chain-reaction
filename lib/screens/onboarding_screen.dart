import 'package:chain_reaction/app_state/onboarding_state.dart';
import 'package:chain_reaction/screens/onboarding_child/screen_one.dart';
import 'package:chain_reaction/screens/onboarding_child/screen_three.dart';
import 'package:chain_reaction/screens/onboarding_child/screen_two.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const List screens = [ScreenOne(), ScreenTwo(), ScreenThree()];
    return Scaffold(
      body: SafeArea(
        child: Consumer<OnboardingState>(
          builder: (context, onboarding, child) {
            return screens[onboarding.currentIndex];
          },
        ),
      ),
    );
  }
}
