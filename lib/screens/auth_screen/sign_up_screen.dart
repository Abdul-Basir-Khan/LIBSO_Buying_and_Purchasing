import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

import '../../themes/app_colors.dart';
import '../../themes/app_text_styles.dart';
import '../../widgets/custom_buttom.dart';
import 'log_in_screen.dart';


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryWhite,
      body: Padding(
        padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top, left: 15, right: 15),
        child: ListView(
          children: [
            const SizedBox(
              height: 5,
            ),
            Center(
              child: Image(
                  image: const AssetImage(
                      "assets/images/sign_up_image/signup.png")),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              'Sign Up',
              textAlign: TextAlign.center,
              style: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFF262626),
                fontSize: 25,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              height: 30.0,
            ),
            SizedBox(
              height: 50.0,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Username",
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(13.0),
                    child: SvgPicture.asset("assets/icon/sign_up/man.svg"),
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
              height: 10.0,
            ),
            SizedBox(
              height: 50.0,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Email",
                  prefixIcon:Padding(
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
              height: 10.0,
            ),
            SizedBox(
              height: 50.0,
              child: TextField(
                decoration: InputDecoration(
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(13.0),
                    child: SvgPicture.asset("assets/icon/sign_up/eye.svg"),
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(13.0),
                    child: SvgPicture.asset("assets/icon/sign_up/password.svg"),
                  ),
                  hintText: "Password",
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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (Context) => const LogInScreen(),
                  ),
                );
              },
              title:
              "Register",
            ),
            TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LogInScreen(),
                    ),
                  );
                },
                child: Center(
                    child: RichText(
                  text: TextSpan(
                      text:
                    "Already have an account?  ",
                      style: AppTextStyles.boldStyle.copyWith(
                          fontSize: 11.0,
                          color: AppColors.fontLightColor,
                          fontWeight: FontWeight.w400),
                      children: [
                        TextSpan(
                          text:
                         "Sign In",
                          style: AppTextStyles.boldStyle.copyWith(
                              fontSize: 11.0,
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w600),
                        )
                      ]),
                ))),
            const SizedBox(
              height: 10.0,
            ),
          ],
        ),
      ),
    );
  }
}
