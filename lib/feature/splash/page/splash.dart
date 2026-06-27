import 'package:bookia_store/core/constant/app_images.dart';
import 'package:bookia_store/core/routes/navigations.dart';
import 'package:bookia_store/core/routes/routes.dart';
import 'package:bookia_store/core/styles/text_styles.dart';
import 'package:bookia_store/core/widgets/custom_svg_picture.dart';
import 'package:bookia_store/feature/splash/cubit/splash_cubit.dart';
import 'package:bookia_store/feature/splash/cubit/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        Future.delayed(Duration(seconds: 2));
        if (state is SplashFailureState) {
          pushReplacement(context, Routes.welcome);
        } else if (state is SplashSuccessState) {
          pushReplacement(context, Routes.main);
        }
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomSvgPicture(path: AppImages.logoSvg),
              Gap(10),
              Text('Order Your Book Now!', style: TextStyles.subtitle2),
            ],
          ),
        ),
      ),
    );
  }
}
