import 'package:check_in_app/core/theme/app_colors.dart';
import 'package:check_in_app/core/theme/app_text_styles.dart';
import 'package:check_in_app/core/widgets/custom_button.dart';
import 'package:check_in_app/features/checkin/presentation/dialogs/checkin_dialog.dart';
import 'package:check_in_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 450,
              padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: const [
                    Color(0xFFF0F0F0),
                    Color(0xFFF0F0F0),
                    Color(0xFFEAD5CB),
                    Color(0xFFD0BFB7),
                    Color(0xFFD7CECA),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                spacing: 30,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {},
                        child: SvgPicture.asset(
                          "assets/icons/optionIcon.svg",
                          width: 10,
                          height: 16,
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: SvgPicture.asset(
                          "assets/icons/download.svg",
                          width: 15,
                          height: 16,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hey Jose",
                            style: AppTextStyles.headingSmall.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "Tuesday 17 June, 2025",
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 41,
                        height: 41,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('assets/images/image.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    decoration: BoxDecoration(
                      color: AppColors.containerBg,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Center(
                      child: Column(
                        spacing: 10,
                        children: [
                          Text(
                            "Working Hours",
                            style: AppTextStyles.bodySecondary.copyWith(
                              fontSize: 13,
                            ),
                          ),

                          Text(
                            "00.00.00 Hrs",
                            style: AppTextStyles.headingLarge.copyWith(
                              color: AppColors.textSecondry,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  CustomButton(
                    text: "Manual Check-in",
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    onPressed: () {
                      showDialog(
                        context: context,
                        barrierColor: AppColors.dark,
                        builder: (context) => const CheckinDialog(),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
