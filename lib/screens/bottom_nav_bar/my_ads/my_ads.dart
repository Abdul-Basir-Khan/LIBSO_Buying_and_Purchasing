import 'package:flutter/material.dart';
import 'package:libso/screens/bottom_nav_bar/my_ads/caption_screen.dart';
import 'package:libso/themes/app_colors.dart';
import 'package:svg_flutter/svg.dart';
import '../../../themes/app_text_styles.dart';
import '../home_screen/home_screen.dart';

class MyAds extends StatefulWidget {
  const MyAds({Key? key}) : super(key: key);

  @override
  State<MyAds> createState() => _MyAdsState();
}

class _MyAdsState extends State<MyAds> {
  final List<AdsModel> myAdsData = [
    AdsModel(
      imagePath: 'assets/images/sign_up_image/Rectangle 955516.png',
      title: 'Dummy Title',
      subTitle: 'Dummy Sub Title',
      date: '11.Mar.2025',
    ),
    AdsModel(
      imagePath: 'assets/images/sign_up_image/Rectangle 955516.png',
      title: 'Dummy Title',
      subTitle: 'Dummy Sub Title',
      date: '11.Mar.2025',
    ),
    AdsModel(
      imagePath: 'assets/images/sign_up_image/Rectangle 955516.png',
      title: 'Dummy Title',
      subTitle: 'Dummy Sub Title',
      date: '11.Mar.2025',
    ),
    AdsModel(
      imagePath: 'assets/images/sign_up_image/Rectangle 955516.png',
      title: 'Dummy Title',
      subTitle: 'Dummy Sub Title',
      date: '11.Mar.2025',
    ),
  ];
  final List<PropertyModel> myPropertyData = [
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),
    PropertyModel(imagePath: "assets/images/product_details/property.png", title: "Property 1", price: "283.22", days: "60"),

  ];
  final List<Category> categories = [
    Category(
        name: 'Furniture & Furnishings', iconPath: 'assets/icon/sign_up/Group 292.svg'),
    Category(name: 'Fashion & Beauty', iconPath: 'assets/icon/sign_up/Group 292 (1).svg'),
    Category(name: 'Parents & Children', iconPath: 'assets/icon/sign_up/Group 292 (2).svg'),
    Category(name: 'Sports & Outdoor Life', iconPath: 'assets/icon/sign_up/Group 292 (3).svg'),
    Category(
        name: 'Electronics & Appliances',
        iconPath: 'assets/icon/sign_up/Group 292 (4).svg'),
    Category(name: 'Garden & Renovation', iconPath: 'assets/icon/sign_up/Group 292 (5).svg'),
    Category(name: 'Car & Caravan', iconPath: 'assets/icon/sign_up/Group 292 (6).svg'),
    Category(name: 'Boat', iconPath: 'assets/icon/sign_up/Group 292 (7).svg'),
    // next page:
    Category(
        name: 'Entertainment & Hobby',
        iconPath: 'assets/icon/sign_up/Group 292 (8).svg'),
    Category(name: 'Animals Equipment', iconPath: 'assets/icon/sign_up/Group 292 (9).svg'),
    Category(name: 'Art Antiques', iconPath: 'assets/icon/sign_up/Group 292 (10).svg'),
    Category(name: 'MC', iconPath: 'assets/icon/sign_up/Group 292 (11).svg'),
  ];
  bool isProperty = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1A1F),
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            Row(
              children: [
                BackButton(
                    onPressed: () {
                      if (isProperty) {
                        setState(() {
                          isProperty = false;
                        });
                      } else {

                      }
                    },
                    color: isProperty==true?AppColors.primaryColor:Colors.white.withOpacity(0.2)),
                const SizedBox(width: 10),
                Text(
                  'My Ads',
                  style: AppTextStyles.boldStyle.copyWith(
                    color: isProperty==true?AppColors.primaryColor:Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                isProperty==true?Text(
                  'Property',
                  style: AppTextStyles.boldStyle.copyWith(
                    color: const Color(0xFFEDEDED),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ):SizedBox(),
                Spacer(),
              ],
            ),
            const SizedBox(height: 10),
          isProperty==false?
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ...List.generate(
                myAdsData.length,
                    (index) {
                  final ad = myAdsData[index];
                  final isLast = index == myAdsData.length - 1;
                  return GestureDetector(
                    onTap: (){
                      setState(() {
                        isProperty=true;
                      });
                    },
                    child: AdsRow(
                      imagePath: ad.imagePath,
                      title: ad.title,
                      subTitle: ad.subTitle,
                      date: ad.date,
                      isLast: isLast,
                    ),
                  );
                },
              ),
              SizedBox(height: 38,),
              Text(
                'Place My Ad',
                style: AppTextStyles.boldStyle.copyWith(
                  color: const Color(0xFFEDEDED),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 21,),
              ...List.generate(
                categories.length,
                    (index) {
                  final ad = categories[index];
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SvgPicture.asset(ad.iconPath,),
                      Text(
                        ad.name,
                        style: AppTextStyles.boldStyle.copyWith(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      )

                    ],
                  );
                },
              ),
            ],
          ):Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ...List.generate(
               myPropertyData.length,
                    (index) {
                  final ad = myPropertyData[index];

                  return GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> CaptionScreen()));
                    },
                    child:PropertyRow(imagePath: ad.imagePath, title: ad.title, price: ad.price, day: ad.days)
                  );
                },
              ),

            ],
          )
          ],
        ),
      ),
    );
  }
}

class AdsRow extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subTitle;
  final String date;
  final bool isLast;

  const AdsRow({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.subTitle,
    required this.date,
    this.isLast = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset(imagePath),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFFEDEDED),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color: const Color(0xFF9D9D9D),
                        ),
                        child: Text(
                          'Demo',
                          style: AppTextStyles.boldStyle.copyWith(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subTitle,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 8,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Date: $date',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFF9D9D9D),
                        fontSize: 8,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 10,),
        if (!isLast)
          const Divider(
            thickness: 0.2,
            height: 10,
            color: Colors.white,
          ),
        SizedBox(height: 10,),
      ],
    );
  }
}


class PropertyRow extends StatelessWidget {
  final String imagePath;
  final String title;
  final String price;
  final String day;

  const PropertyRow({
    super.key,
    required this.imagePath,
    required this.title,
    required this.price,
    required this.day,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(imagePath),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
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
                  SizedBox(height: 5,),
                  Text(
                    '$price kr',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 8,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 5,),
                  Text(
                    '$day Days',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF9D9D9D),
                      fontSize: 8,
                      fontWeight: FontWeight.w400,
                    ),
                  )

                ],
              ),
            ),
            SvgPicture.asset("assets/icon/car_detail/upload.svg")
          ],
        ),
        SizedBox(height: 10,),
          const Divider(
            thickness: 0.2,
            height: 10,
            color: Colors.white,
          ),
        SizedBox(height: 10,),
      ],
    );
  }
}

class AdsModel {
  final String imagePath;
  final String title;
  final String subTitle;
  final String date;

  AdsModel({
    required this.imagePath,
    required this.title,
    required this.subTitle,
    required this.date,
  });
}


class PropertyModel {
  final String imagePath;
  final String title;
  final String price;
  final String days;

  PropertyModel({
    required this.imagePath,
    required this.title,
    required this.price,
    required this.days,
  });
}