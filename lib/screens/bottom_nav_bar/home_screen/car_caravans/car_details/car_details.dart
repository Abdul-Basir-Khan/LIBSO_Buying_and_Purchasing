import 'package:flutter/material.dart';
import 'package:libso/screens/bottom_nav_bar/home_screen/car_caravans/filter_screen/filter_screen.dart';
import 'package:libso/screens/bottom_nav_bar/home_screen/car_caravans/product_details/product_details.dart';
import 'package:libso/screens/bottom_nav_bar/home_screen/map_screen/map_screen.dart';
import 'package:libso/themes/app_text_styles.dart';
import 'package:svg_flutter/svg.dart';

// Model for each ad
class Ad {
  final String imageUrl;
  final String title;
  final String details;
  final String price;
  final String medal;
  final String visibility;
  final bool paidPlacement;

  Ad({
    required this.imageUrl,
    required this.title,
    required this.details,
    required this.price,
    required this.medal,
    required this.visibility,
    this.paidPlacement = false,
  });
}

// Sample data
final List<Ad> ads = [
  Ad(
    imageUrl: 'assets/cars/1.png',
    title: 'BMW I9',
    details: '2019 • 67000 • Manually • Petrol',
    price: '98.000 kr.',
    medal: 'Bronze Medal',
    visibility: 'Private',
    paidPlacement: true,
  ),
  Ad(
    imageUrl: 'assets/cars/2.png',
    title: 'Mercedes Benz S Class',
    details: '2019 • 67000 • Manually • Petrol',
    price: '98.000 kr.',
    medal: 'Bronze Medal',
    visibility: 'Private',
  ),
  // add more ads here...
];

class CarDetails extends StatefulWidget {
  const CarDetails({super.key});

  @override
  State<CarDetails> createState() => _CarDetailsState();
}

class _CarDetailsState extends State<CarDetails> {
  bool isListType = false;
  final List<String> _options = [
    'Created',
    'Model',
    'Dummy Sort',
  ];
  String _selected = 'Created';

  static const Color _selectedColor = Color(0xFF7299DA);
  static const Color _unselectedColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1A1F),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              children: [
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BackButton(
                      color: Color(0xff9D9D9D),
                    ),
                    Text(
                      'Create Ad Agent',
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Filter row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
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
                                        child:FilterScreen(),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 0.50,
                                color: const Color(0xFF9D9D9D),
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                  "assets/icon/car_detail/Vector.svg"),
                              SizedBox(
                                width: 8,
                              ),
                              Text('Filter',
                                  style: AppTextStyles.boldStyle.copyWith(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ))
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: ShapeDecoration(
                          color: const Color(0xFF7299DA),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 8,
                          children: [
                            Text('Passenger Car',
                                style: AppTextStyles.boldStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                )),
                            CircleAvatar(
                              radius: 7,
                              backgroundColor: Color(0xFFF1F1F1),
                              child: Icon(
                                Icons.close,
                                color: Color(0xFF7299DA),
                                size: 10,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Dummy Data label
                Row(
                  children: [
                    Icon(Icons.info, color: Color(0xFF7299DA), size: 16),
                    SizedBox(width: 4),
                    Text('Dummy Data',
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFF7299DA),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ))
                  ],
                ),
                const SizedBox(height: 10),
                // Ads list

                isListType == false
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: List.generate(
                            ads.length, (index) => GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> ProductDetails()));
                            },
                            child: AdCard(ad: ads[index]))),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: List.generate(
                            ads.length, (index) => GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> ProductDetails()));
                            },
                            child: AdCardOne(ad: ads[index]))),
                      ),
                const SizedBox(height: 100),
              ],
            ),
          ),
          Positioned(
            bottom: 15,
            left: 0,
            right: 0,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 40,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  decoration: ShapeDecoration(
                    color: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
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
                              backgroundColor: Color(0xff2B2B2B),
                              builder: (BuildContext context) {
                                return StatefulBuilder(
                                  builder: (context, setModalState) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xff2B2B2B),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: List.generate(_options.length,
                                            (index) {
                                          final option = _options[index];
                                          return Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Radio<String>(
                                                value: option,
                                                groupValue: _selected,
                                                onChanged: (v) {
                                                  setModalState(() {
                                                    _selected = v!;
                                                  });
                                                },
                                                fillColor: MaterialStateProperty
                                                    .resolveWith<Color>(
                                                  (states) {
                                                    return states.contains(
                                                            MaterialState
                                                                .selected)
                                                        ? _selectedColor
                                                        : _unselectedColor;
                                                  },
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Text(
                                                option,
                                                style: AppTextStyles.boldStyle
                                                    .copyWith(
                                                  color: _selected == option
                                                      ? _selectedColor
                                                      : _unselectedColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          },
                          child: SvgPicture.asset(
                              "assets/icon/car_detail/Vector (1).svg")),
                      SizedBox(
                        width: 15,
                      ),
                      VerticalDivider(
                        thickness: 1,
                        width: 1,
                        color: Colors.white,
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      GestureDetector(
                          onTap: () {
                            setState(() {
                              isListType = !isListType;
                            });
                          },
                          child: isListType == false
                              ? SvgPicture.asset(
                                  "assets/icon/car_detail/lines.svg")
                              : SvgPicture.asset(
                                  "assets/icon/car_detail/Vector (2).svg")),
                      SizedBox(
                        width: 15,
                      ),
                      VerticalDivider(
                        thickness: 1,
                        width: 1,
                        color: Colors.white,
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => MapScreen()));
                          },
                          child: SvgPicture.asset(
                              "assets/icon/car_detail/Group.svg")),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class AdCard extends StatelessWidget {
  final Ad ad;

  const AdCard({Key? key, required this.ad}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  ad.imageUrl,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              if (ad.paidPlacement)
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7299DA),
                      borderRadius:
                          BorderRadius.only(topLeft: Radius.circular(10)),
                    ),
                    child: Text('Paid Placement',
                        style: AppTextStyles.boldStyle.copyWith(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.w500,
                        )),
                  ),
                ),
              Positioned(
                top: 12,
                right: 12,
                child: Icon(Icons.favorite_border, color: Colors.white),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ad.title,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    )),
                const SizedBox(height: 10),
                Text(ad.details,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFFEDEDED),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    )),
                const SizedBox(height: 10),
                Text(ad.price,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: Color(0xFF7299DA),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    )),
                const SizedBox(height: 10),
                Text(ad.medal,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFFEDEDED),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    )),
                Text(ad.visibility,
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFFEDEDED),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AdCardOne extends StatelessWidget {
  final Ad ad;

  AdCardOne({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 15),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFF2A2A2A),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      ad.imageUrl,
                      height: 92,
                      width: 129,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(ad.title,
                            style: AppTextStyles.boldStyle.copyWith(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            )),
                        const SizedBox(height: 10),
                        Text(ad.details,
                            style: AppTextStyles.boldStyle.copyWith(
                              color: const Color(0xFFEDEDED),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            )),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ad.price,
                      style: AppTextStyles.boldStyle.copyWith(
                        color: Color(0xFF7299DA),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      )),
                  const SizedBox(height: 10),
                  Text(ad.medal,
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      )),
                  Text(ad.visibility,
                      style: AppTextStyles.boldStyle.copyWith(
                        color: const Color(0xFFEDEDED),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      )),
                ],
              ),
            ],
          ),
        ),
        if (ad.paidPlacement)
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF7299DA),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(10)),
              ),
              child: Text('Paid Placement',
                  style: AppTextStyles.boldStyle.copyWith(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.w500,
                  )),
            ),
          ),
        Positioned(
            top: 12,
            right: 12,
            child: Icon(Icons.favorite_border, color: Colors.white))
      ],
    );
  }
}
