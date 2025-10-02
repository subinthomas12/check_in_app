import 'package:check_in_app/core/theme/app_colors.dart';
import 'package:check_in_app/core/theme/app_text_styles.dart';
import 'package:check_in_app/core/widgets/custom_appbar.dart';
import 'package:check_in_app/core/widgets/custom_button.dart';
import 'package:check_in_app/core/widgets/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckInPage extends StatelessWidget {
  const CheckInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      appBar: CustomAppBar(backIconAsset: "assets/icons/backArrow.svg"),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Center(
          child: Column(
            spacing: 30,

            children: [
              Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Check-in",
                    style: AppTextStyles.headingMedium.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  Text(
                    "Select Check-in Type",
                    style: AppTextStyles.subtitle.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              Container(
                padding: EdgeInsets.symmetric(vertical: 30, horizontal: 25),
                decoration: BoxDecoration(
                  color: Color(0x80828282),
                  border: Border.all(width: 1, color: AppColors.light),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  spacing: 30,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 15,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.dark,
                        border: Border.all(width: 1, color: AppColors.light),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/image.png",
                            fit: BoxFit.cover,
                            width: 28,
                            height: 35,
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Worker",
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: AppColors.light,
                            ),
                          ),
                        ],
                      ),
                    ),
                    CustomDropdown(
                      hintText: "Projects",
                      items: ["Project 1", "Project 2", "Project 3"],
                      onChanged: (value) {
                        debugPrint("Selected project: $value");
                      },
                    ),

                    CustomDropdown(
                      hintText: "Gates",
                      items: ["Gate 1", "Gate 2", "Gate 3"],
                      onChanged: (value) {
                        debugPrint("Selected gate: $value");
                      },
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Work Type',
                          style: GoogleFonts.dmSans(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.light,
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Row(
                              children: [
                                Radio(
                                  value: 'Budget',
                                  groupValue: 'Budget',
                                  onChanged: null,
                                  activeColor: AppColors.light,
                                ),
                                Text(
                                  'Budget',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.light,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Row(
                              children: [
                                Radio(
                                  value: 'Issue',
                                  groupValue: 'Issue',
                                  onChanged: null,
                                  activeColor: Colors.white,
                                ),
                                Text(
                                  'Issue',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.light,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),

                    CustomButton(text: "Check-in", onPressed: () {}),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
