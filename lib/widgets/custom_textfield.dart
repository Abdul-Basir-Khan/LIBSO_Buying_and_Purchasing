import 'package:flutter/material.dart';

import '../themes/app_colors.dart';
import '../themes/app_text_styles.dart';


class CustomTextField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? controller;
  final bool isPassword;
  final Widget? prefixIcon;
  final bool readOnly;
  final Color? disableBorderColor;
  final Color? hintColor;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    this.hintText,
    this.controller,
    this.isPassword = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.readOnly = false, this.disableBorderColor, this.hintColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: TextFormField(
        style: AppTextStyles.boldStyle.copyWith(
          color: AppColors.lightBlack,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
        controller: controller,
        readOnly: readOnly,
        obscureText: isPassword,
        validator: validator,
        decoration: InputDecoration(
          hintText: hintText,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
          ),
          hintStyle: AppTextStyles.boldStyle.copyWith(
            color: hintColor??AppColors.lightBlack,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                  width: 0.20,
                  color: disableBorderColor??AppColors.primaryBlack)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              width: 0.20,
                color: AppColors.primaryColor),
          ),
        ),
      ),
    );
  }
}
