import 'package:flutter/material.dart';
import 'package:libso/themes/app_text_styles.dart';
import 'package:libso/widgets/custom_buttom.dart';
import 'package:svg_flutter/svg.dart';

class MarkFilter extends StatelessWidget {
  const MarkFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: 43,
            height: 4,
            decoration: ShapeDecoration(
              color: const Color(0xFF9D9D9D),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            BackButton(
              color: Colors.white.withOpacity(0.20),
            ),
            SizedBox(
              width: 10,
            ),
            Text('Mark',
                style: AppTextStyles.boldStyle.copyWith(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                )),
          ],
        ),
        SizedBox(
          height: 16,
        ),
        SizedBox(
          height: 33,
          child: TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search for words in the Ad',
              hintStyle: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFFDADADA),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(7),
                child: SvgPicture.asset("assets/icon/sign_up/Vector.svg"),
              ),
              filled: true,
              fillColor: const Color(0xff363B3F),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 24,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                'Mark',
                style: AppTextStyles.boldStyle.copyWith(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '9',
              style: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFF9D9D9D),
                fontSize: 8,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Icon(
              Icons.keyboard_arrow_right_rounded,
              color: Colors.white.withOpacity(0.20),size: 10,
            )
          ],
        ),
        SizedBox(
          height: 16,
        ),
        Divider(
          thickness: 0.20,
          height: 0.20,
          color: Colors.white,
        ),
        SizedBox(
          height: 16,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                'Abarth',
                style: AppTextStyles.boldStyle.copyWith(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '9',
              style: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFF9D9D9D),
                fontSize: 8,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Icon(
              Icons.keyboard_arrow_right_rounded,
              color: Colors.white.withOpacity(0.20),size: 10,
            )
          ],
        ),
        SizedBox(
          height: 16,
        ),
        Divider(
          thickness: 0.20,
          height: 0.20,
          color: Colors.white,
        ),
        SizedBox(
          height: 16,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                'Aiways',
                style: AppTextStyles.boldStyle.copyWith(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '9',
              style: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFF9D9D9D),
                fontSize: 8,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Icon(
              Icons.keyboard_arrow_right_rounded,
              color: Colors.white.withOpacity(0.20),size: 10,
            )
          ],
        ),
        SizedBox(
          height: 16,
        ),
        Divider(
          thickness: 0.20,
          height: 0.20,
          color: Colors.white,
        ),
        SizedBox(
          height: 16,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                'Audi',
                style: AppTextStyles.boldStyle.copyWith(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '9',
              style: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFF9D9D9D),
                fontSize: 8,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Icon(
              Icons.keyboard_arrow_right_rounded,
              color: Colors.white.withOpacity(0.20),size: 10,
            )
          ],
        ),
        SizedBox(
          height: 16,
        ),
        Divider(
          thickness: 0.20,
          height: 0.20,
          color: Colors.white,
        ),
        SizedBox(
          height: 16,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                'Austin',
                style: AppTextStyles.boldStyle.copyWith(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '9',
              style: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFF9D9D9D),
                fontSize: 8,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Icon(
              Icons.keyboard_arrow_right_rounded,
              color: Colors.white.withOpacity(0.20),size: 10,
            )
          ],
        ),
        SizedBox(
          height: 16,
        ),
        Divider(
          thickness: 0.20,
          height: 0.20,
          color: Colors.white,
        ),
        SizedBox(
          height: 16,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                'Bedford',
                style: AppTextStyles.boldStyle.copyWith(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '9',
              style: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFF9D9D9D),
                fontSize: 8,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Icon(
              Icons.keyboard_arrow_right_rounded,
              color: Colors.white.withOpacity(0.20),size: 10,
            )
          ],
        ),
        SizedBox(
          height: 16,
        ),
        Divider(
          thickness: 0.20,
          height: 0.20,
          color: Colors.white,
        ),
        SizedBox(
          height: 16,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                'Bentley',
                style: AppTextStyles.boldStyle.copyWith(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '9',
              style: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFF9D9D9D),
                fontSize: 8,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Icon(
              Icons.keyboard_arrow_right_rounded,
              color: Colors.white.withOpacity(0.20),size: 10,
            )
          ],
        ),
        SizedBox(
          height: 16,
        ),
      ],
    );
  }
}
