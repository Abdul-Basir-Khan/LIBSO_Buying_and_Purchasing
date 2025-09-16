import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:libso/screens/bottom_nav_bar/my_ads/add_category/add_category.dart';
import 'package:libso/themes/app_text_styles.dart';
import 'package:svg_flutter/svg.dart';

class PlayForPic extends StatelessWidget {
  const PlayForPic({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1A1F),
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
          children: [
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AddCategory()));
                    },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Skip Over',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF7299DA),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Text(
              'Play for Pictures',
              style: AppTextStyles.boldStyle.copyWith(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 17,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15,vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 13,),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF363B3F),
                      borderRadius: BorderRadius.circular(10)
                    ),
                  ),
                  SizedBox(height: 6,),
                  Text(
                    '0 / 5',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFFEDEDED),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10,),
            DottedBorder(
              radius: Radius.circular(7),
            dashPattern: [5,2],
            color: const Color(0xFF9D9D9D),
            borderType: BorderType.RRect,
              child: Container(
               padding: EdgeInsets.symmetric(horizontal: 15,vertical: 33),
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset("assets/cars/Group 1000006950.svg"),
                      SizedBox(height: 14,),
                      Text(
                        'Play for Pictures',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFFEDEDED),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 14,),
                      Text(
                        'It is a long established fact that a reader\nwill be distracted',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFF9D9D9D),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 14,),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7),
                          color: const Color(0xFF5CCBFF),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Choose from the Gallery',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.boldStyle.copyWith(
                                color: const Color(0xFF2A2A2A),
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      )

                    ],
                  ),
                ),
              )
            )


          ],
        ),
      ),
    );
  }
}
