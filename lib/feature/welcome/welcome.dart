import 'package:bookia_store/core/constant/app_images.dart';
import 'package:bookia_store/core/routes/navigations.dart';
import 'package:bookia_store/core/routes/routes.dart';
import 'package:bookia_store/core/styles/colors.dart';
import 'package:bookia_store/core/styles/text_styles.dart';
import 'package:bookia_store/core/widgets/custom_svg_picture.dart';
import 'package:bookia_store/core/widgets/main_utton.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.bg,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned(
            right: 20,
            left: 20,
            top: 0,
            bottom: 0,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Column(
                children: [
                  Spacer(flex: 2),
                  CustomSvgPicture(path: AppImages.logoSvg),
                  Gap(30),
                  Text('Order Your Book Now!', style: TextStyles.subtitle1),
                  Spacer(flex: 5),
                  MainButton(
                    text: "Login",
                    onPressed: () {
                      pushTo(context, Routes.login);
                    },
                  ),
                  Gap(15),
                  MainButton(
                    text: "Register",
                    onPressed: () {
                      pushTo(context, Routes.register);
                    },
                    bgColor: AppColors.backgroundColor,
                    borderColor: AppColors.darkColor,
                    textColor: AppColors.darkColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
