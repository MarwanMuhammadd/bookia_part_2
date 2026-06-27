import 'package:bookia_store/core/constant/app_images.dart';
import 'package:bookia_store/core/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';

enum TypeDialog { error, success }

void showToast(
  BuildContext context,
  String errorMsg, [
  TypeDialog type = TypeDialog.error,
]) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(10),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: type == TypeDialog.error
          ? AppColors.errorColor
          : AppColors.primaryColor,
      content: Row(
        children: [
          Icon(
            type == TypeDialog.error ? Icons.error : Icons.check_circle,
            color: AppColors.backgroundColor,
            size: 20,
          ),
          const Gap(10),
          Text(errorMsg),
        ],
      ),
    ),
  );
}

void showLoadingDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => Center(child: Lottie.asset(AppImages.loadingJson)),
  );
}
