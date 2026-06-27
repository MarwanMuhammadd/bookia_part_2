import 'package:bookia_store/core/constant/app_images.dart';
import 'package:bookia_store/feature/auth/presentation/widgets/social_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SocialLogin extends StatelessWidget {
  const SocialLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider()),
            Gap(40),
            Text("Or"),
            Gap(40),
            Expanded(child: Divider()),
          ],
        ),
        Gap(20),
        SocialButton(
          image: AppImages.googleSvg,
          label: 'Continue with Google',
          onTap: () {},
        ),
        Gap(10),
        SocialButton(
          image: AppImages.appleSvg,
          label: 'Continue with Facebook',
          onTap: () {},
        ),
      ],
    );
  }
}
