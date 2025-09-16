import 'package:flutter/material.dart';
import 'package:libso/themes/app_text_styles.dart';
import 'package:libso/widgets/custom_buttom.dart';
import 'package:svg_flutter/svg.dart';

import '../../home_screen.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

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
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      BackButton(
                        color: Color(0xff9D9D9D),
                      ),
                      Spacer(),
                      SvgPicture.asset(
                          "assets/images/product_details/Group.svg"),
                      SizedBox(
                        width: 26,
                      ),
                      SvgPicture.asset(
                          "assets/images/product_details/Vector.svg"),
                      SizedBox(
                        width: 26,
                      ),
                      SvgPicture.asset(
                          "assets/images/product_details/Vector (1).svg"),
                      SizedBox(
                        width: 10,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 22,
                  ),
                  Image.asset(
                      "assets/images/product_details/Rectangle 955515.png"),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    spacing: 10,
                    children: [
                      Expanded(
                          child: Image.asset(
                              "assets/images/product_details/Rectangle 955516.png")),
                      Expanded(
                          child: Image.asset(
                              "assets/images/product_details/Rectangle 955517.png")),
                      Expanded(
                          child: Image.asset(
                              "assets/images/product_details/Rectangle 955518.png")),
                    ],
                  ),
                  SizedBox(
                    height: 19,
                  ),
                  Text(
                    'BMW I9',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    '1, 2',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFFEDEDED),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Text(
                    'Price',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFFEDEDED),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '16.999 kr',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF7299DA),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
              color: Color(0xFF2A2A2A),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ReUsableForProductDetails(
                            iconPath:
                                "assets/images/product_details/Vector (2).svg",
                            title: "Model",
                            subTitle: "2023"),
                        SizedBox(
                          height: 24,
                        ),
                        ReUsableForProductDetails(
                            iconPath:
                                "assets/images/product_details/Vector (4).svg",
                            title: "Gear Type",
                            subTitle: "Manual"),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ReUsableForProductDetails(
                            iconPath:
                                "assets/images/product_details/Group 1000006915.svg",
                            title: "Kilometer",
                            subTitle: "182.000"),
                        SizedBox(
                          height: 24,
                        ),
                        ReUsableForProductDetails(
                            iconPath:
                                "assets/images/product_details/Vector (3).svg",
                            title: "Propellant",
                            subTitle: "Petrol"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 36),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Description',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: 18,
                    ),
                    Text(
                      'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for \'lorem ipsum\' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).\n\nIt is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. \n\nThe point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for \'lorem ipsum\' will uncover many web sites still in their infancy. \n\nVarious versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).\n\nIt is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English.\n\nMany desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for \'lorem ipsum\' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).\n',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 36,),
                    Text(
                      'Specifications',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: 24,),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            spacing: 24,
                            children: [
                              ReUsableForCarDetails(title: "Model",subTitle: "2023",),
                              ReUsableForCarDetails(title: "Gear Type",subTitle: "Manual",),

                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            spacing: 24,
                            children: [
                              ReUsableForCarDetails(title: "Kilometer",subTitle: "183.000",),
                              ReUsableForCarDetails(title: "Propellant",subTitle: "Petrol",),

                            ],
                          ),
                        ),

                      ],
                    ),
                    SizedBox(height: 36,),
              Text(
                'Seller\'s Self-Declaration',
              style: AppTextStyles.boldStyle.copyWith(
              color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
                    SizedBox(height: 18,),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Dummy Data\n',
                            style: AppTextStyles.boldStyle.copyWith(
                              color: const Color(0xFFEDEDED),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: '\nIt is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. \n\nMany desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for \'lorem ipsum\' will uncover many web sites still in their infancy. \n\n',
                            style: AppTextStyles.boldStyle.copyWith(
                              color: const Color(0xFFEDEDED),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextSpan(
                            text: 'Question? Answer\n\nQuestion? Answer\n\nQuestion? Answer',
                            style:AppTextStyles.boldStyle.copyWith(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24,),
                    CustomButton(onTap: (){}, title: "Send Message",borderRadius: 7,),


                  ]),
            ),
            Image.asset("assets/images/product_details/Rectangle 955520.png"),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 36),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children:
              [
                Text(
                  'Useful Links',
                  style: AppTextStyles.boldStyle.copyWith(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 18,),
                Text(
                  'Dummy Link 1',
                  style: AppTextStyles.boldStyle.copyWith(
                    color: const Color(0xFF0094FF),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12,),
                Text(
                  'Dummy Link 2',
                  style: AppTextStyles.boldStyle.copyWith(
                    color: const Color(0xFF0094FF),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 24,),
                Text(
                  'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. ',
                  style: AppTextStyles.boldStyle.copyWith(
                    color: const Color(0xFFEDEDED),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 36,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Announce ID',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '11223344',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
                SizedBox(height: 28,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Announce ID',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    Text(
                      '11223344',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
                SizedBox(height: 36,),
                Text(
                  'Recommendations',
                  style: AppTextStyles.boldStyle.copyWith( color: const Color(0xFFEDEDED),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,),
                ),
                const SizedBox(height: 16),
                // The grid takes the remaining space and scrolls internally
                RecommendationGrid(),

              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class ReUsableForProductDetails extends StatelessWidget {
  final String iconPath;
  final String title;
  final String subTitle;

  const ReUsableForProductDetails(
      {super.key,
      required this.iconPath,
      required this.title,
      required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SvgPicture.asset(iconPath),
        SizedBox(
          width: 10,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.boldStyle.copyWith(
                color: const Color(0xFFEDEDED),
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              subTitle,
              style: AppTextStyles.boldStyle.copyWith(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        )
      ],
    );
  }
}

class ReUsableForCarDetails extends StatelessWidget {

  final String title;
  final String subTitle;

  const ReUsableForCarDetails(
      {super.key,
        required this.title,
        required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.boldStyle.copyWith(
            color: const Color(0xFFEDEDED),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          subTitle,
          style: AppTextStyles.boldStyle.copyWith(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        )
      ],
    );
  }
}
