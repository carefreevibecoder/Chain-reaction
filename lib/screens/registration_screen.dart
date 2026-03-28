import 'package:chain_reaction/constants/app_colors.dart';
import 'package:chain_reaction/logic/text_form_logic.dart';
import 'package:chain_reaction/reuseable/custome_text_form.dart';
import 'package:chain_reaction/reuseable/icon_text_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  bool _acceptAggrement = true;
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  final TextEditingController _email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _form,
            child: ListView(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset("images/chain-reaction-logo.png", height: 50),
                    Text(
                      "Chain Reaction",
                      style: TextStyle(
                        fontSize: 25,
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Text(
                  "Start your",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                ),
                Text(
                  "momentum",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                  ),
                ),
                Text(
                  'Build unbreakable habits with precision.',
                  style: TextStyle(color: AppColors.textColor),
                ),
                SizedBox(height: 40),
                Card(
                  color: AppColors.neutralColor,
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Full name",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: 5),
                        CustomeTextForm(
                          controller: _name,
                          validator: (name) => TextFormLogic.validateName(name),
                          hint: "John Doe",
                          fillColor: Color(0xFFEEF1F3),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Email address",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: 5),
                        CustomeTextForm(
                          controller: _email,
                          validator: (email) =>
                              TextFormLogic.validateEmail(email),
                          hint: "example@domain.com",
                          fillColor: Color(0xFFEEF1F3),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Password",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: 5),
                        CustomeTextForm(
                          controller: _password,
                          validator: (password) =>
                              TextFormLogic.validatePassword(password),
                          hint: "******",
                          fillColor: Color(0xFFEEF1F3),
                        ),

                        SizedBox(height: 20),
                        Text(
                          "Confirm password",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: 5),
                        CustomeTextForm(
                          controller: _confirmPassword,
                          validator: (password) =>
                              TextFormLogic.validatePassword(password),
                          hint: "******",
                          fillColor: Color(0xFFEEF1F3),
                        ),
                        SizedBox(height: 30),
                        ListTile(
                          leading: Checkbox(
                            fillColor: WidgetStatePropertyAll(
                              AppColors.primaryColor,
                            ),
                            checkColor: AppColors.neutralColor,
                            value: _acceptAggrement,
                            onChanged: (bool? value) {
                              setState(() {
                                _acceptAggrement = value!;
                              });
                            },
                          ),
                          title: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'I agree to the',
                                  style: TextStyle(color: Colors.black),
                                ),
                                TextSpan(
                                  text: 'Terms of Service',
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {},
                                ),
                                TextSpan(
                                  text: ' and acknowledge the ',
                                  style: TextStyle(color: Colors.black),
                                ),
                                TextSpan(
                                  text: 'Privacy Policy.',
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {},
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        IconTextButton(
                          onTap: () {
                            if (_form.currentState!.validate()) {
                              if (!_acceptAggrement) {
                                Fluttertoast.showToast(
                                  msg: "Please accept app terms and conditions",
                                  toastLength: Toast.LENGTH_LONG,
                                );
                              }
                              if (_confirmPassword.text != _password.text) {
                                Fluttertoast.showToast(
                                  msg:
                                      "Confirmation password is not the same as password",
                                  toastLength: Toast.LENGTH_LONG,
                                );
                              }
                            }
                          },
                          borderRadius: 20,
                          size: 20,
                          iconData: Icons.arrow_forward,
                          text: "Create Account",
                          color: AppColors.neutralColor,
                          padding: 10,
                          backgroundColor: AppColors.primaryColor,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Center(child: Text("Already have an account?")),
                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      "Log in",
                      style: TextStyle(color: AppColors.primaryColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
