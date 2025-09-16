import 'package:flutter/material.dart';
import 'package:libso/screens/bottom_nav_bar/my_ads/add_category/add_screen.dart';
import 'package:libso/themes/app_colors.dart';
import 'package:libso/themes/app_text_styles.dart';
import 'package:libso/widgets/custom_buttom.dart';
import 'package:svg_flutter/svg.dart';

class AddCategory extends StatefulWidget {
  const AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  final List tabData=[
    'Sell',
    'Give Away',
    'Buy',
  ];
  int _currentIndex=0;
  bool _isPrivacyPolicy = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1A1F),
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: ListView(
          padding:  EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Text(
                  'Close',
                  style: AppTextStyles.boldStyle.copyWith(
                    color: const Color(0xFF7299DA),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 50),
               color:  const Color(0xFF363B3F),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.center,
                mainAxisAlignment:MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/sign_up_image/Vector.png")
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 15),
              color: const Color(0xFF2A2A2A),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset("assets/images/product_details/camera.svg"),
                      SizedBox(height: 10,),
                      Text(
                        'Camera',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFF9D9D9D),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset("assets/images/product_details/photo.svg"),
                      SizedBox(height: 10,),
                      Text(
                        'Gallery',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFF9D9D9D),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset("assets/images/product_details/upload.svg"),
                      SizedBox(height: 10,),
                      Text(
                        'Organizer',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFF9D9D9D),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

              ],),
            ),
            Divider(thickness: 0.2,height: 0.2,color: Colors.white,),
            SizedBox(height: 24,),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 15),
              color: const Color(0xFF2A2A2A),
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF363B3F),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List.generate(tabData.length, (index)=> Expanded(
                        child: GestureDetector(
                          onTap: (){
                            setState(() {
                              _currentIndex=index;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                            
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(7),
                              color:_currentIndex==index? Color(0xFF999999):Colors.transparent
                          ),
                            child: Center(
                              child: Text(
                                tabData[index],
                                textAlign: TextAlign.center,
                                style: AppTextStyles.boldStyle.copyWith(
                                  color: _currentIndex==index?Color(0xFFEDEDED):Color(0xFF9D9D9D),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            )
                          ),
                        ),
                      ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24,),
                  Text(
                    'Category',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                ],),
            ),
            Divider(thickness: 0.2,height: 0.2,color: Colors.white,),
            SizedBox(height: 24,),

            Container(
            color: const Color(0xFF2A2A2A),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 10,
                children: [
                  SizedBox(height: 5,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Ad Headline',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFF9D9D9D),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Divider(thickness: 0.2,height: 0.2,color: Colors.white,),


                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Description',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFF9D9D9D),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Divider(thickness: 0.2,height: 0.2,color: Colors.white,),


                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Price',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFF9D9D9D),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Divider(thickness: 0.2,height: 0.2,color: Colors.white,),

                ],
              ),
            ),
      SizedBox(height: 24,),
            Container(
              color: const Color(0xFF2A2A2A),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 10,
                children: [
                  SizedBox(height: 5,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child:

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Postal Code',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.boldStyle.copyWith(
                            color: const Color(0xFF9D9D9D),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'Postal Office',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.boldStyle.copyWith(
                            color: const Color(0xFF9D9D9D),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      SvgPicture.asset("assets/images/product_details/lock.svg")
                      ],
                    )
                  ),
                  Divider(thickness: 0.2,height: 0.2,color: Colors.white,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      spacing: 2,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Limited Profile',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.boldStyle.copyWith(
                                color: const Color(0xFF9D9D9D),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Checkbox(
                              value: _isPrivacyPolicy,
                              onChanged: (value) {
                                setState(() {
                                  _isPrivacyPolicy = value ?? false;
                                });
                              },
                              activeColor:AppColors.primaryColor,
                            ),
                          ],
                        ),
                        Text(
                          'It is a long established fact that a reader will be distracted by the readable content.',
                          style: AppTextStyles.boldStyle.copyWith(
                            color: const Color(0xFF9D9D9D),
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(thickness: 0.2,height: 0.2,color: Colors.white,),

                ],
              ),
            ),
            SizedBox(height: 18,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'You must correct the ',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: 'category',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFF7299DA),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: ' and at least 3 other fields',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 18,
                children: [
                  Container(
                   padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                    decoration: ShapeDecoration(
                      color: const Color(0xFF2A2A2A),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 1,
                          color: const Color(0xFF9D9D9D),
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                    child: Center(
                      child:  Text(
                        'See Preview',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFF7299DA),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  CustomButton(onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>AddScreen()));


                  }, title: "Next",borderRadius:7,)
                ],
              ),
            ),
            SizedBox(height: 24,),
          ],
        ),
      ),
    );
  }
}
