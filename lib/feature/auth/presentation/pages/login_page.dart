import 'package:bookia_store/core/constant/app_images.dart';
import 'package:bookia_store/core/routes/navigations.dart';
import 'package:bookia_store/core/routes/routes.dart';
import 'package:bookia_store/core/styles/text_styles.dart';
import 'package:bookia_store/core/widgets/custom_svg_picture.dart';
import 'package:bookia_store/core/widgets/custom_text_form_field.dart';
import 'package:bookia_store/core/widgets/dialogs.dart';
import 'package:bookia_store/core/widgets/main_utton.dart';
import 'package:bookia_store/core/widgets/my_body_view.dart';
import 'package:bookia_store/feature/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:bookia_store/feature/auth/presentation/cubit/auth_cubit/auth_state.dart';
import 'package:bookia_store/feature/auth/presentation/widgets/auth_footer.dart';
import 'package:bookia_store/feature/auth/presentation/widgets/social_login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'dart:developer';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<AuthCubit>();
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoadingState) {
          log("loading");
          showLoadingDialog(context);
          pop(context);
        } else if (state is AuthSuccessState) {
          log("success");

          pushToBase(context, Routes.main);
        } else {
          showToast(context, "error");
          pop(context);
          log("error");
        }
      },
      child: Scaffold(
        body: MyBodyView(
          child: SingleChildScrollView(
            child: Form(
              key: cubit.formKey,
              autovalidateMode: AutovalidateMode.onUnfocus,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      pop(context);
                    },
                    child: CustomSvgPicture(path: AppImages.backSvg),
                  ),
                  Gap(32),
                  Row(
                    children: [
                      Text(
                        'Welcome back! Glad \n to see you, Again!',
                        style: TextStyles.headline,
                      ),
                    ],
                  ),
                  Gap(32),
                  CustomTextFormField(
                    hintText: 'Enter your email',
                    controller: cubit.emailController,
                  ),
                  Gap(16),
                  CustomTextFormField(
                    hintText: 'Enter your Password',
                    controller: cubit.passwordController,
                  ),
                  Gap(16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(onTap: () {}, child: Text("Forget Password?")),
                    ],
                  ),
                  Gap(32),
                  MainButton(
                    text: "Login",
                    onPressed: () {
                      if (cubit.formKey.currentState!.validate()) {
                        cubit.login();
                      }
                    },
                  ),
                  Gap(30),
                  SocialLogin(),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: AuthFooter(
          label: 'Don\'t have an account?',
          buttonLabel: 'Sign Up',
          onTap: () {},
        ),
      ),
    );
  }
}
