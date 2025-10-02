import 'package:check_in_app/core/theme/app_colors.dart';
import 'package:check_in_app/core/theme/app_text_styles.dart';
import 'package:check_in_app/core/widgets/custom_button.dart';
import 'package:check_in_app/core/widgets/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckinDialog extends StatelessWidget {
  const CheckinDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.dark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Check-in",
                    style: AppTextStyles.headingMedium.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Select Check-in Type",
                    style: AppTextStyles.subtitle.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.symmetric(vertical: 30, horizontal: 25),
                decoration: BoxDecoration(
                  color: Color(0x80828282),
                  border: Border.all(width: 1, color: AppColors.light),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  spacing: 40,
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
                            "assets/images/worker.png",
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
                    Column(
                      spacing: 20,
                      children: [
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
                      ],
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
                          spacing: 10,
                          children: [
                            Row(
                              children: [
                                Radio<String>(
                                  value: 'Budget',

                                  fillColor:
                                      WidgetStateProperty.resolveWith<Color>((
                                        states,
                                      ) {
                                        if (states.contains(
                                          WidgetState.selected,
                                        )) {
                                          return AppColors.dark;
                                        }
                                        return Colors.transparent;
                                      }),
                                  side: const BorderSide(
                                    color: AppColors.light,
                                    width: 1,
                                  ),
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

                            Row(
                              children: [
                                Radio<String>(
                                  value: 'Issue',

                                  fillColor:
                                      WidgetStateProperty.resolveWith<Color>((
                                        states,
                                      ) {
                                        if (states.contains(
                                          WidgetState.selected,
                                        )) {
                                          return AppColors.dark;
                                        }
                                        return Colors.transparent;
                                      }),
                                  side: const BorderSide(
                                    color: AppColors.light,
                                    width: 1,
                                  ),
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

                    CustomButton(
                      text: "Check-in",
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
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
