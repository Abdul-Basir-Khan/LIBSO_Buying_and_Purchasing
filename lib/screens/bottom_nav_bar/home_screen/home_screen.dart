import 'package:flutter/material.dart';
import 'package:libso/themes/app_colors.dart';
import 'package:svg_flutter/svg.dart';

import '../../../themes/app_text_styles.dart';
import 'car_caravans/car_caravans.dart'; // if you use SVGs, otherwise use Image.asset

// ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
// ┃  Models                                                       ┃
// ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

class Category {
  final String name;
  final String iconPath;

  Category({required this.name, required this.iconPath});
}

class Recommendation {
  final String label;
  final String title;
  final String price;
  final String imagePath;

  Recommendation({
    required this.label,
    required this.title,
    required this.price,
    required this.imagePath,
  });
}

// ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
// ┃  Sample Data                                              ┃
// ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

final List<Category> categories = [
  Category(
      name: 'Furniture &\nFurnishings', iconPath: 'assets/icon/sign_up/Group 292.svg'),
  Category(name: 'Fashion &\nBeauty', iconPath: 'assets/icon/sign_up/Group 292 (1).svg'),
  Category(name: 'Parents &\nChildren', iconPath: 'assets/icon/sign_up/Group 292 (2).svg'),
  Category(name: 'Sports &\nOutdoor Life', iconPath: 'assets/icon/sign_up/Group 292 (3).svg'),
  Category(
      name: 'Electronics &\nAppliances',
      iconPath: 'assets/icon/sign_up/Group 292 (4).svg'),
  Category(name: 'Garden &\nRenovation', iconPath: 'assets/icon/sign_up/Group 292 (5).svg'),
  Category(name: 'Car &\nCaravan', iconPath: 'assets/icon/sign_up/Group 292 (6).svg'),
  Category(name: 'Boat', iconPath: 'assets/icon/sign_up/Group 292 (7).svg'),
  // next page:
  Category(
      name: 'Entertainment\n& Hobby',
      iconPath: 'assets/icon/sign_up/Group 292 (8).svg'),
  Category(name: 'Animals &\nEquipment', iconPath: 'assets/icon/sign_up/Group 292 (9).svg'),
  Category(name: 'Art &\nAntiques', iconPath: 'assets/icon/sign_up/Group 292 (10).svg'),
  Category(name: 'MC', iconPath: 'assets/icon/sign_up/Group 292 (11).svg'),
];

final List<Recommendation> recommendations = [
  Recommendation(
    label: 'Demo',
    title: 'Spanish House',
    price: '548000 kr.',
    imagePath: 'assets/images/sign_up_image/Rectangle 955515.png',
  ),
  Recommendation(
    label: 'Demo',
    title: 'Led Light',
    price: '678 kr.',
    imagePath: 'assets/images/sign_up_image/Rectangle 955515 (1).png',
  ),
  Recommendation(
    label: 'Demo',
    title: 'Led Light',
    price: '678 kr.',
    imagePath: 'assets/images/sign_up_image/Rectangle 955515 (2).png',
  ),
  Recommendation(
    label: 'Demo',
    title: 'Led Light',
    price: '678 kr.',
    imagePath: 'assets/images/sign_up_image/Rectangle 955515 (3).png',
  ),
  // add more…
];

// ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
// ┃  Home Screen                                              ┃
// ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);
  void _onCategoryTap(BuildContext context, Category cat) {
    if (cat.name.contains('Car &\nCaravan')) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CarAndCaravanScreen()),
      );
    }
    // add more navigations for other categories here...
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1A1F),
      body:Padding(
        padding:  EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _LocationRow(),
            const SizedBox(height: 24),
            const _SearchField(),
            const SizedBox(height: 24),
            Text(
              'Categories',
              style: AppTextStyles.boldStyle.copyWith( color: const Color(0xFFEDEDED),
                fontSize: 16,
                fontWeight: FontWeight.w500,)
            ),
            CategoryCarousel(onTap: _onCategoryTap),
            const SizedBox(height: 20),
            Text(
              'Recommendations',
              style: AppTextStyles.boldStyle.copyWith( color: const Color(0xFFEDEDED),
                fontSize: 16,
                fontWeight: FontWeight.w500,),
            ),
            const SizedBox(height: 16),
            // The grid takes the remaining space and scrolls internally
            RecommendationGrid(),
          ],
        ),
      ),
    );
  }
}

// ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
// ┃  Location + Language Selector                            ┃
// ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

class _LocationRow extends StatelessWidget {
  const _LocationRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text('Location',
                  style: AppTextStyles.boldStyle.copyWith(
                    color: const Color(0xFFEDEDED),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  )),
              SizedBox(
                height: 10,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.location_on_outlined,
                      color: AppColors.primaryColor, size: 20),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    'Johar Town, Lahore',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: const Color(0xFF7299DA),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
        padding: EdgeInsets.symmetric(horizontal: 2,vertical: 2),
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              side: BorderSide(
                width: 1,
                color: const Color(0xFFDADADA),
              ),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: Colors.transparent,
                child:SvgPicture.asset("assets/icon/sign_up/Mask group.svg"),
              ),
              SizedBox(width: 10,),
              Text(
                'English',
                style: AppTextStyles.boldStyle.copyWith( color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,)
              ),
              SizedBox(width: 10,),
              Icon(Icons.keyboard_arrow_down_rounded,color: Color(0xff9D9D9D),)
            ],
          ),
        ),
      ],
    );
  }
}

// ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
// ┃  Search Field                                            ┃
// ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return

      SizedBox(
      height: 50,
      child: TextField(
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: const TextStyle(color: Colors.white38),
          prefixIcon:Padding(
            padding: const EdgeInsets.all(13),
            child: SvgPicture.asset("assets/icon/sign_up/Vector.svg"),
          ),
          filled: true,
          fillColor: Color(0xff1B1A1F),
          contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide:BorderSide(
              color: Color(0xffDADADA)
            )
          ),
           focusedBorder:  OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide:BorderSide(
                    color: Color(0xffDADADA)
                )
            )
        ),

      ),
    );
  }
}

// ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
// ┃  Category Carousel (4×2 per page)                        ┃
// ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛


class CategoryCarousel extends StatefulWidget {
  final void Function(BuildContext, Category) onTap;
  const CategoryCarousel({Key? key, required this.onTap}) : super(key: key);

  @override
  State<CategoryCarousel> createState() => _CategoryCarouselState();
}

class _CategoryCarouselState extends State<CategoryCarousel> {
  late final List<List<Category>> _pages;
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _pages = [
      for (var i = 0; i < categories.length; i += 8)
        categories.sublist(i, (i + 8).clamp(0, categories.length))
    ];
    _controller = PageController();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: PageView.builder(
        controller: _controller,
        itemCount: _pages.length,
        itemBuilder: (_, pageIndex) {
          final items = _pages[pageIndex];
          return GridView.count(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.8,
            children: items.map((cat) {
              return _CategoryItem(
                cat: cat,
                onTap: () => widget.onTap(context, cat),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final Category cat;
  final VoidCallback onTap;
  const _CategoryItem({required this.cat, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          SvgPicture.asset(cat.iconPath, width: 32, height: 32),
          const SizedBox(height: 8),
          Text(
            cat.name,
            textAlign: TextAlign.center,
            style: AppTextStyles.boldStyle.copyWith(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
// ┃  Recommendations Grid (2 per row)                        ┃
// ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

class RecommendationGrid extends StatelessWidget {
  const RecommendationGrid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: recommendations.length,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (_, i) => _RecommendationItem(recommendations[i]),
    );
  }
}

class _RecommendationItem extends StatelessWidget {
  final Recommendation rec;

  const _RecommendationItem(this.rec);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 8,right: 8,top: 12,bottom: 5),
      decoration: BoxDecoration(
        border: Border.all(
            width: 0.5,
            color: Color(0xFF9D9D9D)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Stack(
            children: [
              Container(
                width: double.infinity,
                height: 114,
                decoration: ShapeDecoration(
                  image: DecorationImage(
                    image:AssetImage(  rec.imagePath,),
                    fit: BoxFit.cover,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              Positioned(
                  right: 8,top: 8,
                  child: Icon(Icons.favorite_border_rounded,color: Colors.white,))
            ],
          ),
          SizedBox(height: 10,),
          Text(rec.label,
              style: AppTextStyles.boldStyle.copyWith(
                color: Color(0xFFDADADA),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              )),
          const SizedBox(height: 4),
          Text(rec.title,
              style:AppTextStyles.boldStyle.copyWith(   color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              )),
          const SizedBox(height: 4),
          Text(rec.price,
              style:AppTextStyles.boldStyle.copyWith(      color: const Color(0xFF7299DA),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              )),
        ],
      ),
    );
  }
}
