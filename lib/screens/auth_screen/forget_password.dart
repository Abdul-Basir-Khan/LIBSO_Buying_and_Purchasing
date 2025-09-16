import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';

import '../../themes/app_colors.dart';
import '../../themes/app_text_styles.dart';
import '../../widgets/custom_buttom.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryWhite,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primaryWhite,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(
            Icons.arrow_back,
            color: Color(0xffAFAFAF),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 08),
        child: ListView(
          children: [
            const SizedBox(
              height: 10,
            ),
            Center(
              child: Image(
                  image: const AssetImage(
                      "assets/images/sign_up_image/Group.png")),
            ),
            const SizedBox(
              height: 50,
            ),
            Text(
               "Password Reset",
                textAlign: TextAlign.center,
                style: AppTextStyles.boldStyle.copyWith(
                    color:Color(0xFF262626),
                    fontSize: 25.0,
                    fontWeight: FontWeight.w600)),
            const SizedBox(
              height: 44.0,
            ),

            SizedBox(
              height: 50.0,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Email",
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(13.0),
                    child: SvgPicture.asset("assets/icon/sign_up/mail.svg"),
                  ),
                  hintStyle: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xffBFBFBF),
                      fontSize: 12.0,
                      fontWeight: FontWeight.w400),
                  enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                          color: AppColors.textFieldBorderColor),
                      borderRadius: BorderRadius.circular(10)),
                  focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                          color: AppColors.textFieldBorderColor),
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            const SizedBox(
              height: 30.0,
            ),
            CustomButton(
              onTap: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (Context) => const BottomNavAppBar(),
                //   ),
                // );
              },
              title:
              "Send Request",

            ),
            const SizedBox(
              height: 10.0,
            ),
          ],
        ),
      ),
    );
  }
}
