import 'package:flutter/material.dart';

import '../themes/app_colors.dart';
import '../themes/app_text_styles.dart';


class ButtonWithPrefixIcon extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final Widget icon;

  const ButtonWithPrefixIcon(
      {super.key,
      required this.onTap,
      required this.title,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.primaryWhite,
          boxShadow: [
            BoxShadow(
              blurRadius: 3,
              offset: Offset(0, 4),
              // color: AppColors.primaryGray.withOpacity(0.50)
            )
          ],
          // border: Border.all(color: AppColors.primaryGray.withOpacity(0.50)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            icon,
            const SizedBox(
              width: 25,
            ),
            Text(
              title,
              style: AppTextStyles.boldStyle.copyWith(
                  color: AppColors.fontColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
