import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:libso/widgets/custom_buttom.dart';
import 'package:libso/widgets/custom_textfield.dart';

import '../../../../themes/app_colors.dart';
import '../../../../themes/app_text_styles.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1A1F),
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Close',
                          style: AppTextStyles.boldStyle.copyWith(
                            color: const Color(0xFF9D9D9D),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        'Ad',
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFFEDEDED),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(),
                    ],
                  ),
                  SizedBox(
                    height: 23,
                  ),
                  Text(
                    'Photos',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Please include as many ',
                          style: AppTextStyles.boldStyle.copyWith(
                            color: const Color(0xFF9D9D9D),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text:
                              'accurate product details (logos, labels, warnings, safety information or QR codes)',
                          style: AppTextStyles.boldStyle.copyWith(
                            color: const Color(0xFFEDEDED),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' when you create your ad, to improve its quality and increase your chance of success.',
                          style: AppTextStyles.boldStyle.copyWith(
                            color: const Color(0xFF9D9D9D),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 18,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      DottedBorder(
                          radius: Radius.circular(7),
                          dashPattern: [5, 2],
                          color: const Color(0xFF9D9D9D),
                          borderType: BorderType.RRect,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 40, vertical: 40),
                            child: Center(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add_circle_outline_rounded,
                                      color: const Color(0xFF9D9D9D),
                                      size: 30,
                                    )
                                  ]),
                            ),
                          )),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          spacing: 8,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              spacing: 10,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: List.generate(
                                3,
                                (index) => Expanded(
                                  child: DottedBorder(
                                      radius: Radius.circular(7),
                                      dashPattern: [5, 2],
                                      color: const Color(0xFF9D9D9D),
                                      borderType: BorderType.RRect,
                                      child: Container(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 25),
                                      )),
                                ),
                              ),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              spacing: 10,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: List.generate(
                                3,
                                (index) => Expanded(
                                  child: DottedBorder(
                                      radius: Radius.circular(7),
                                      dashPattern: [5, 2],
                                      color: const Color(0xFF9D9D9D),
                                      borderType: BorderType.RRect,
                                      child: Container(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 25),
                                      )),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: 24,
            ),
            Container(
              padding: EdgeInsets.all(16),
              color: const Color(0xFF2A2A2A),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Title',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8,),
                  CustomTextField(
                    disableBorderColor:  Color(0xFF9D9D9D),
                  ),
                  SizedBox(height: 2,),
                  Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          'Mention Important features like color, brand and size.',
                          style: AppTextStyles.boldStyle.copyWith(
                            color: const Color(0xFF7299DA),
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        '0/60',
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFFEDEDED),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24,),
                  Text(
                    'Category',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8,),
                  CustomTextField(
                    hintText: "Select Category",
                    readOnly: true,
                    hintColor:  const Color(0xFF9D9D9D),
                    suffixIcon: Icon(Icons.keyboard_arrow_down_rounded,color: Color(0xFF9D9D9D),),
                    disableBorderColor:  Color(0xFF9D9D9D),
                  ),

                  SizedBox(height: 24,),
                  Text(
                    "Description",
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8,),
                  TextFormField(
                    maxLines: 6,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: AppColors.lightBlack,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      hintStyle: AppTextStyles.boldStyle.copyWith(
                        color: AppColors.lightBlack,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),

                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                              width: 0.20,
                              color: Color(0xFF9D9D9D),)),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(
                            width: 0.20,
                            color: AppColors.primaryColor),
                      ),
                    ),
                  ),

                  SizedBox(height: 2,),
                  Text(
                    'Describe the condition of the product, important features and why you are selling it.',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF7299DA),
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 15,),

                ],
              ),
            ),
            SizedBox(
              height: 24,
            ),
            Container(
              padding: EdgeInsets.all(16),
              color: const Color(0xFF2A2A2A),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    spacing: 10,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Price Type',
                              style: AppTextStyles.boldStyle.copyWith(
                                color: const Color(0xFF9D9D9D),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8,),
                            CustomTextField(
                              readOnly: true,
                              hintColor:  const Color(0xFF9D9D9D),
                              hintText: "Asking Price",
                              suffixIcon: Icon(Icons.keyboard_arrow_down_rounded,color: Color(0xFF9D9D9D),),
                              disableBorderColor:  Color(0xFF9D9D9D),
                            ),

                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Price',
                              style: AppTextStyles.boldStyle.copyWith(
                                color: const Color(0xFF9D9D9D),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8,),
                            CustomTextField(
                              prefixIcon: Icon(Icons.euro,color:Color(0xFF9D9D9D) ,),
                              disableBorderColor:  Color(0xFF9D9D9D),
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24,),

                  Text(
                    'Bids from',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8,),
                  CustomTextField(
                    hintText: "€ 0,00",
                    hintColor: Color(0xffEDEDED),
                    disableBorderColor:  Color(0xFF9D9D9D),
                  ),

                  SizedBox(height: 24,),
                  Text(
                    'Contact Details',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8,),
                  CustomTextField(
                    readOnly: true,
                    hintText: "Email/Messages",hintColor: Color(0xff9D9D9D),
                    suffixIcon: Icon(Icons.keyboard_arrow_down_rounded,color: Color(0xFF9D9D9D),),
                    disableBorderColor:  Color(0xFF9D9D9D),
                  ),
                  SizedBox(height: 18,),
                ],
              ),
            ),
            SizedBox(height: 24,),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Dummy Data ',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text: 'Terms & Condition',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFF7299DA),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text: ' of this Ad.',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24,),
            Divider(thickness: 0.2,color: Colors.white,height: 0.2,),
            SizedBox(height: 24,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(onTap: (){}, title: "Post Ad",borderRadius: 7,),
            ),
            SizedBox(height: 24,),
          ],
        ),
      ),
    );
  }
}
