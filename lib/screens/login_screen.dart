import 'package:chain_reaction/constants/app_colors.dart';
import 'package:chain_reaction/constants/routes.dart';
import 'package:chain_reaction/logic/text_form_logic.dart';
import 'package:chain_reaction/reuseable/custome_text_form.dart';
import 'package:chain_reaction/reuseable/icon_text_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Image.asset('images/speed-icon.png'),
            SizedBox(width: 10),
            Text(
              "Chain Reaction",
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _form,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome\nBack.',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 50,
                    fontWeight: FontWeight.w900,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Your momentum is waiting. Don't break the chain.",
                  style: TextStyle(fontSize: 15, color: AppColors.textColor),
                ),
                SizedBox(height: 30),
                Text("Email address"),
                SizedBox(height: 5),
                CustomeTextForm(
                  validator: (String? email) =>
                      TextFormLogic.validateEmail(email),
                  hint: "Example@emailcom",
                  fillColor: Color(0xFFEEF1F3),
                  controller: _email,
                ),
                SizedBox(height: 30),
                Text("Password"),
                SizedBox(height: 5),
                CustomeTextForm(
                  validator: (String? password) =>
                      TextFormLogic.validatePassword(password),
                  controller: _password,
                  obsecure: true,
                  hint: "******",
                  fillColor: Color(0xFFEEF1F3),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pushNamed(
                        context,
                        Routes.forgetpasswordScreen,
                      ),
                      child: Text(
                        "Forget password?",
                        textAlign: TextAlign.right,
                        style: TextStyle(color: AppColors.primaryColor),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                IconTextButton(
                  onTap: () {
                    // if (_form.currentState!.validate()) {}
                    Navigator.popAndPushNamed(context, Routes.onboardingScreen);
                  },
                  borderRadius: 20,
                  size: 20,
                  iconData: Icons.arrow_forward,
                  text: "Sign in",
                  color: AppColors.neutralColor,
                  padding: 10,
                  backgroundColor: AppColors.primaryColor,
                ),
                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("New to reaction?"),
                    TextButton(
                      onPressed: () => Navigator.pushNamed(
                        context,
                        Routes.registrationScreen,
                      ),
                      child: Text(
                        "Create Account",
                        textAlign: TextAlign.right,
                        style: TextStyle(color: AppColors.primaryColor),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
