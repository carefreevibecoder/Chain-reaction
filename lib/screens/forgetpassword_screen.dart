import 'package:chain_reaction/constants/app_colors.dart';
import 'package:chain_reaction/logic/text_form_logic.dart';
import 'package:chain_reaction/reuseable/custome_text_form.dart';
import 'package:chain_reaction/reuseable/icon_text_button.dart';
import 'package:flutter/material.dart';

class ForgetpasswordScreen extends StatelessWidget {
  const ForgetpasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _email = TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.primaryColor),
        title: Text(
          "Chain Reaction",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w900,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 25, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lock_reset, color: AppColors.primaryColor, size: 35),
                SizedBox(height: 20),
                Text(
                  "Reset the Chain",
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 30),
                ),
                Text(
                  "Lost your spark? Enter your email and we'll send a recovery link to get your habits back in motion.",
                  style: TextStyle(fontSize: 15),
                ),
                SizedBox(height: 60),
                Text(
                  "RECOVERY EMAIL",
                  style: TextStyle(color: AppColors.textColor),
                ),
                SizedBox(height: 5),
                CustomeTextForm(
                  fillColor: Color(0xFFEEF1F3),

                  hint: "email@domain.com",
                  controller: _email,
                  validator: (String? text) =>
                      TextFormLogic.validateEmail(text),
                ),
                SizedBox(height: 20),
                IconTextButton(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {}
                  },
                  borderRadius: 20,
                  iconData: Icons.flash_on,
                  text: "Send Recovery Link",
                  color: AppColors.neutralColor,
                  padding: 10,
                  backgroundColor: AppColors.primaryColor,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
