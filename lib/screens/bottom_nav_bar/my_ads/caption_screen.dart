import 'package:flutter/material.dart';
import 'package:libso/screens/bottom_nav_bar/my_ads/play_for_pic/play_for_pic.dart';
import 'package:libso/themes/app_text_styles.dart';
import 'package:svg_flutter/svg.dart';


class CaptionScreen extends StatelessWidget {
  const CaptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1A1F),
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Caption',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10,),
                  Text(
                    'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFFEDEDED),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayForPic(
                  )));

                },
                child: Container(
                  width: double.infinity,
                  color:  Color(0xFF2A2A2A),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.center,mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset("assets/cars/Group.svg")
                    ],
                  ),
                ),
              ),  
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 10,
                children: [

                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      color:Color(0xFF2A2A2A),
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                    SvgPicture.asset("assets/cars/Group 1000006950.svg")
                                  ],
                                ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      color:Color(0xFF2A2A2A),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/cars/Group 1000006950.svg")
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      color:Color(0xFF2A2A2A),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/cars/Group 1000006950.svg")
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      color:Color(0xFF2A2A2A),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/cars/Group 1000006950.svg")
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10,),







          ],
        ),
      ),
    );
  }
}
