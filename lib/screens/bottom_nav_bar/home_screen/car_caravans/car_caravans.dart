import 'package:flutter/material.dart';
import 'package:libso/screens/bottom_nav_bar/home_screen/car_caravans/car_details/car_details.dart';
import 'package:libso/themes/app_text_styles.dart';
import 'package:svg_flutter/svg.dart'; // for SVG icons

class CategoryItem {
  final String name;
  final String count;
  final String iconPath;
  CategoryItem({required this.name, required this.count, required this.iconPath});
}

class VehicleItem {
  final String name;
  final String count;
  final String imagePath;
  VehicleItem({required this.name, required this.count, required this.imagePath});
}

// ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
// ┃  Sample Data                                              ┃
// ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛


final List<VehicleItem> _vehicles = [
  VehicleItem(name: 'Family Car', count: '4,235', imagePath: 'assets/cars/Rectangle 955514.png'),
  VehicleItem(name: 'Van',        count: '3,147', imagePath: 'assets/cars/Rectangle 955514 (1).png'),
  VehicleItem(name: 'Micro Car',  count: '5,376', imagePath: 'assets/cars/Rectangle 955514 (2).png'),
  VehicleItem(name: 'Super Car',  count: '12',    imagePath: 'assets/cars/Rectangle 955514 (3).png'),
  VehicleItem(name: 'Super Car',  count: '12',    imagePath: 'assets/cars/Rectangle 955514 (4).png'),
  VehicleItem(name: 'Super Car',  count: '12',    imagePath: 'assets/cars/Rectangle 955514 (5).png'),
  // add more as needed…
];

final List<CategoryItem> _categories = [
  CategoryItem(name: 'Cars',            count: '16,400', iconPath: 'assets/icons/car.svg'),
  CategoryItem(name: 'Trailers',        count: '5,400',  iconPath: 'assets/icons/trailer.svg'),
  CategoryItem(name: 'Caravans',        count: '2,823',  iconPath: 'assets/icons/caravan.svg'),
  CategoryItem(name: 'Vans',            count: '7,891',  iconPath: 'assets/icons/van.svg'),
  CategoryItem(name: 'Motor Homes',     count: '3,100',  iconPath: 'assets/icons/motor_home.svg'),
  CategoryItem(name: 'Car Accessories', count: '1,823',  iconPath: 'assets/icons/accessory.svg'),
  // next “page”:
  CategoryItem(name: 'Caravans',         count: '26,829', iconPath: 'assets/icons/caravan.svg'),
  CategoryItem(name: 'Motor Home Parts', count: '3,823',  iconPath: 'assets/icons/parts.svg'),
  CategoryItem(name: 'Car Accessories',  count: '14,831', iconPath: 'assets/icons/accessory.svg'),
];

class CarAndCaravanScreen extends StatefulWidget {
  const CarAndCaravanScreen({Key? key}) : super(key: key);

  @override
  _CarAndCaravanScreenState createState() => _CarAndCaravanScreenState();
}

class _CarAndCaravanScreenState extends State<CarAndCaravanScreen> {
  late final List<List<CategoryItem>> _pages;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    // chunk into pages of 6
    _pages = [
      for (var i = 0; i < _categories.length; i += 6)
        _categories.sublist(i, (i + 6).clamp(0, _categories.length))
    ];
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1A1F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B1A1F),
        elevation: 0,
        leading: const BackButton(color: Color(0xff9D9D9D)),
        title: Text(
          'Car & Caravan',
          style: AppTextStyles.boldStyle.copyWith(
            color: const Color(0xFFEDEDED),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // top icon
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                'assets/icon/sign_up/car.svg',
              ),
            ],
          ),
          SizedBox(height: 24,),
          // categories page‐view
          SizedBox(
            height: 160,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              itemBuilder: (context, pageIndex) {
                final items = _pages[pageIndex];
                return GridView.count(
                  padding: EdgeInsets.only(right: 5),
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,       // <-- 3 per row
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.7,   // adjust as needed for your card shape
                  children: items.map((cat) {
                    return _CategoryCard(cat: cat);
                  }).toList(),
                );
              },
            ),
          ),

          const Divider(color: Colors.white24),
          const SizedBox(height: 36),
          Text(
            'Find the right car for you',
            style: AppTextStyles.boldStyle.copyWith(   color: const Color(0xFFEDEDED),
              fontSize: 16,
              fontWeight: FontWeight.w500,)
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 190,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _vehicles.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, i) {
                return _VehicleCard(vehicle: _vehicles[i]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final CategoryItem cat;
  const _CategoryCard({required this.cat});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cat.name,
            style: AppTextStyles.boldStyle.copyWith(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            cat.count,
            style: AppTextStyles.boldStyle.copyWith(
              color: const Color(0xFFEDEDED),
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
// ┃  Vehicle Card Widget                                     ┃
// ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

class _VehicleCard extends StatelessWidget {
  final VehicleItem vehicle;
  const _VehicleCard({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> CarDetails()));
      },
      child: Container(
      width: 144,
      height: 190,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.50, 0.38),
          end: Alignment(0.50, 1.00),
          colors: [Colors.black.withValues(alpha: 0.10), Colors.black],
        ),
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(vehicle.imagePath,)),
          borderRadius: BorderRadius.circular(10),
      ),
      child:

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,

          children: [
            Text(vehicle.name,
                style: AppTextStyles.boldStyle.copyWith(      color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                )),
            const SizedBox(height: 4),
            Text(vehicle.count,
                style:AppTextStyles.boldStyle.copyWith(     color: const Color(0xFFEDEDED),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                )),
          ],
        ),
      ),
    );
  }
}
