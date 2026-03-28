import 'package:chain_reaction/app_state/onboarding_state.dart';
import 'package:chain_reaction/screens/forgetpassword_screen.dart';
import 'package:chain_reaction/screens/login_screen.dart';
import 'package:chain_reaction/screens/onboarding_screen.dart';
import 'package:chain_reaction/screens/profile_avatar_selection_screen.dart';
import 'package:chain_reaction/screens/registration_screen.dart';
import 'package:chain_reaction/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'constants/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => OnboardingState())],
      child: MaterialApp(
        theme: ThemeData(textTheme: GoogleFonts.interTextTheme()),
        routes: {
          Routes.splashScreen: (_) => SplashScreen(),
          Routes.loginScreen: (_) => LoginScreen(),
          Routes.forgetpasswordScreen: (_) => ForgetpasswordScreen(),
          Routes.registrationScreen: (_) => RegistrationScreen(),
          Routes.onboardingScreen: (_) => OnboardingScreen(),
          Routes.profileAvatarSelectionScreen: (_) => ProfileAvatarSelection(),
        },
        initialRoute: Routes.splashScreen,
        debugShowCheckedModeBanner: false,
      ),
    ),
  );
}
