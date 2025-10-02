import 'package:check_in_app/core/theme/app_colors.dart';
import 'package:check_in_app/core/theme/app_text_styles.dart';
import 'package:check_in_app/core/widgets/custom_appbar.dart';
import 'package:check_in_app/core/widgets/custom_button.dart';
import 'package:check_in_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      appBar: CustomAppBar(
        backIconAsset: "assets/icons/backArrow.svg",
        onBackTap: () {},
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(50, 50, 50, 50),
          child: Column(
            spacing: 60,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // headlines
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Login", style: AppTextStyles.headingLarge),
                  SizedBox(height: 10),
                  Text(
                    "Welcome back to your account",
                    style: AppTextStyles.headingSmall,
                  ),
                ],
              ),

              // inputs
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Phone Number", style: AppTextStyles.inputLabel),
                  SizedBox(height: 10),
                  TextFormField(
                    style: AppTextStyles.input,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.inputBg,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          width: 0.5,
                          color: AppColors.light,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          width: 0.5,
                          color: AppColors.light,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          width: 0.5,
                          color: AppColors.light,
                        ),
                      ),

                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          width: 0.5,
                          color: AppColors.light,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text("Passcode", style: AppTextStyles.inputLabel),
                  SizedBox(height: 10),
                  Pinput(
                    length: 4,
                    separatorBuilder: (index) => const SizedBox(width: 16),
                    defaultPinTheme: PinTheme(
                      width: 50,
                      height: 50,
                      textStyle: AppTextStyles.input,
                      decoration: BoxDecoration(
                        color: AppColors.inputBg,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.gray),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: true,
                            onChanged: (_) {},
                            activeColor: AppColors.primary,
                            visualDensity: VisualDensity.compact,
                          ),
                          InkWell(
                            onTap: () {},
                            child: Text(
                              "Remember Password",
                              style: AppTextStyles.body,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Forgot Password?",
                        style: AppTextStyles.bodyPrimary,
                      ),
                    ],
                  ),
                ],
              ),

              // login button
              Column(
                children: [
                  CustomButton(
                    text: "Login",
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.mainNavigation);
                    },
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have account?", style: AppTextStyles.body),
                      SizedBox(width: 3),
                      InkWell(
                        onTap: () {},
                        child: Text(
                          "Register",
                          style: AppTextStyles.bodyPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
