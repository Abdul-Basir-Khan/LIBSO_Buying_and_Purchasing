import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';

import '../../../../themes/app_text_styles.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  bool isActive=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration:  BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage("assets/images/sign_up_image/Group 1000022213.png"))
        ),
        child: Padding(
          padding: EdgeInsets.only(top:MediaQuery.of(context).padding.top,),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Color(0xff1B1A1F),
                      child: Icon(Icons.close,color: Colors.white,),
                    ),
                  ),
                  isActive==false?
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 14,vertical: 6),
                    decoration: BoxDecoration(
                        color: Color(0xff1B1A1F),
                        borderRadius: BorderRadius.circular(7),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SvgPicture.asset("assets/icon/car_detail/Vector.svg"),
                        SizedBox(width: 8,),
                        Text(
                            'Filter',
                            style: AppTextStyles.boldStyle.copyWith( color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,)
                        )
                      ],
                    ),
                  ):Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        padding:EdgeInsets.symmetric(vertical: 5),
                  decoration: ShapeDecoration(
                  color: const Color(0xFF1B1A1F),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
      ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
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
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Container(
                                                    width: 43,
                                                    height: 4,
                                                    decoration: ShapeDecoration(
                                                      color: const Color(0xFF9D9D9D),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(7),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 20),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: SizedBox(
                                                          height: 33,
                                                          child: TextField(
                                                            style: const TextStyle(color: Colors.white),
                                                            decoration: InputDecoration(
                                                              hintText: 'Search',
                                                              hintStyle: AppTextStyles.boldStyle.copyWith(
                                                                color: const Color(0xFFDADADA),
                                                                fontSize: 14,
                                                                fontWeight: FontWeight.w400,
                                                              ),
                                                              prefixIcon: Padding(
                                                                padding: const EdgeInsets.all(6),
                                                                child: SvgPicture.asset(
                                                                    "assets/icon/sign_up/Vector.svg"),
                                                              ),
                                                              suffixIcon: const Icon(
                                                                Icons.mic_rounded,
                                                                color: Color(0xffDADADA),
                                                                size: 20,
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
                                                      ),
                                                      const SizedBox(width: 10),
                                                      CircleAvatar(
                                                        backgroundColor: Colors.transparent,
                                                        radius: 15,backgroundImage: AssetImage("assets/icon/car_detail/Image (4).png"),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 20),
                                                  // ... any other children
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.asset("assets/icon/car_detail/2.svg"),
                              ),
                            ),
                            SizedBox(height: 5),
                            Divider(thickness: 0.5,height: 0.5,color: Colors.white,),
                            SizedBox(height: 5,),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.asset("assets/icon/car_detail/3.svg"),
                            ),

                          ],
                        ),
                      ),
                      SizedBox(height: 10,),
                      SvgPicture.asset("assets/icon/car_detail/3d.svg"),
                    ],
                  ),


                ],
              ),
              Spacer(),
              Row(crossAxisAlignment:
                CrossAxisAlignment.center
                ,mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        isActive=!isActive;
                      });
                    },
                    child: CircleAvatar(
                      radius: 23,
                      backgroundColor: Color(0xff1B1A1F),
                      child:SvgPicture.asset("assets/icon/car_detail/1.svg"),
                    ),
                  ),
                  CircleAvatar(
                    radius: 23,
                    backgroundColor: Color(0xff1B1A1F),
                    child:SvgPicture.asset("assets/icon/car_detail/3.svg"),
                  ),

                ],
              ),



            ],
          ),
        ),
      ),
    );
  }
}
