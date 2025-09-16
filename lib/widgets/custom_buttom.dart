import 'package:flutter/material.dart';

import '../themes/app_colors.dart';
import '../themes/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback  onTap;
  final String  title;
  final double? borderRadius;
  const CustomButton({Key? key, required this.onTap, required this.title, this.borderRadius}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      InkWell(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius?? 30),
            color:AppColors.primaryColor,),
        child: Center(
          child: Text(
            title,
            style: AppTextStyles.boldStyle.copyWith( fontWeight: FontWeight.w600,
                fontSize: 14,
                color:AppColors.primaryWhite),
          ),
        ),
      ),
    );
  }
}
