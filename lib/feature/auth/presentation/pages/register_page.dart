import 'dart:developer';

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

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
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
          log("error");
          showToast(context, "Error");
          pop(context);
        }
      },

      child: Scaffold(
        body: MyBodyView(
          child: SingleChildScrollView(
            child: Form(
              key: context.read<AuthCubit>().formKey,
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
                        'Hello! Register to get \n started',
                        style: TextStyles.headline,
                      ),
                    ],
                  ),
                  Gap(32),
                  CustomTextFormField(
                    hintText: 'Username',
                    controller: context.read<AuthCubit>().nameController,
                  ),
                  Gap(16),
                  CustomTextFormField(
                    hintText: 'Email',
                    controller: context.read<AuthCubit>().emailController,
                  ),
                  Gap(16),
                  CustomTextFormField(
                    hintText: 'Password',
                    controller: context.read<AuthCubit>().passwordController,
                  ),
                  Gap(16),
                  CustomTextFormField(
                    hintText: 'Confirm Password',
                    controller: context
                        .read<AuthCubit>()
                        .passwordConfirmationController,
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
                    text: "Register",
                    onPressed: () {
                      if (context
                          .read<AuthCubit>()
                          .formKey
                          .currentState!
                          .validate()) {
                        context.read<AuthCubit>().register();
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
          label: 'Already have an account?',
          buttonLabel: 'Login',
          onTap: () {
            pushTo(context, Routes.login);
          },
        ),
      ),
    );
  }
}
