import 'package:flutter/material.dart';
import 'package:libso/screens/bottom_nav_bar/home_screen/car_caravans/filter_screen/kilometer_filter/kilometer_filter.dart';
import 'package:libso/screens/bottom_nav_bar/home_screen/car_caravans/filter_screen/map_filter/map_filter.dart';
import 'package:libso/screens/bottom_nav_bar/home_screen/car_caravans/filter_screen/mark_filter/mark_filter.dart';
import 'package:libso/themes/app_text_styles.dart';
import 'package:libso/widgets/custom_buttom.dart';
import 'package:svg_flutter/svg.dart';


class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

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
            Spacer(),
            Text(
              'Car For Sale',
              style: AppTextStyles.boldStyle.copyWith( color: const Color(0xFF7299DA),
                fontSize: 12,
                fontWeight: FontWeight.w600,)
            ),
            SizedBox(width: 10),
            Icon(Icons.keyboard_arrow_down_rounded,color: Color(0xFF7299DA),),
            Spacer(),
            Text(
              'Reset',
              style: AppTextStyles.boldStyle.copyWith(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 16,),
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
                child: SvgPicture.asset(
                    "assets/icon/sign_up/Vector.svg"),
              ),
              filled: true,
              fillColor: const Color(0xff363B3F),
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 0, horizontal: 16),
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
        SizedBox(height: 16,),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 17,),
              height: 30,
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: BorderSide(width: 0.20, color: Colors.white),
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Retailer',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 15,),
                  VerticalDivider(thickness: 0.20,width: 0.20, color: Colors.white),
                  SizedBox(width: 15,),
                  Text(
                    'Private',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),SizedBox(width: 10,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 17,),
              height: 30,
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: BorderSide(width: 0.20, color: Colors.white),
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'New Today',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),),

          ],
        ),
        SizedBox(height: 36,),
        GestureDetector(
          onTap: () {
            showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                ),
              ),
              backgroundColor: const Color(0xff2B2B2B),
              builder: (BuildContext context) {
                return StatefulBuilder(
                  builder: (context, setModalState) {
                    return Padding(
                      // this pushes the sheet up when the keyboard appears
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: SingleChildScrollView(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xff2B2B2B),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.all(16.0),
                          child:
                        MarkFilter()
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
          child: Text(
            'Mark',
            style: AppTextStyles.boldStyle.copyWith(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: 16,),
        Divider(thickness: 0.20,height: 0.20,color: Colors.white,),
        SizedBox(height: 16,),

        GestureDetector(
          onTap: () {
            showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                ),
              ),
              backgroundColor: const Color(0xff2B2B2B),
              builder: (BuildContext context) {
                return StatefulBuilder(
                  builder: (context, setModalState) {
                    return Padding(
                      // this pushes the sheet up when the keyboard appears
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: SingleChildScrollView(
                        child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xff2B2B2B),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child:
                           KilometerFilter()
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
          child: Text(
            'Kilometer',
            style: AppTextStyles.boldStyle.copyWith(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: 16,),
        Divider(thickness: 0.20,height: 0.20,color: Colors.white,),
        SizedBox(height: 16,),

        Text(
          'Price',
          style: AppTextStyles.boldStyle.copyWith(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 16,),
        Divider(thickness: 0.20,height: 0.20,color: Colors.white,),
        SizedBox(height: 16,),

        Text(
          'Weight',
          style: AppTextStyles.boldStyle.copyWith(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 16,),
        Divider(thickness: 0.20,height: 0.20,color: Colors.white,),
        SizedBox(height: 16,),

        GestureDetector(
          onTap: () {
            showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                ),
              ),
              backgroundColor: const Color(0xff2B2B2B),
              builder: (BuildContext context) {
                return StatefulBuilder(
                  builder: (context, setModalState) {
                    return Padding(
                      // this pushes the sheet up when the keyboard appears
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: SingleChildScrollView(
                        child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xff2B2B2B),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child:
                          MapFilter(

                          )
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
          child: Text(
            'Map',
            style: AppTextStyles.boldStyle.copyWith(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: 16,),
        Divider(thickness: 0.20,height: 0.20,color: Colors.white,),
        SizedBox(height: 16,),

        CustomButton(onTap: (){}, title: "See 16.934 Results",borderRadius: 7,),

      ],
    );
  }
}
