import 'package:fashion/models/categoty_model.dart';
// import 'package:fashion/pages/products_screen.dart';
// import 'package:fashion/pages/product_detais_screen.dart';
import 'package:fashion/pages/products_screen.dart';
import 'package:fashion/products/products_details.dart';
import 'package:fashion/widgets/app_bar.dart';
import 'package:fashion/widgets/vid2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<CategotyModel> category = [
    CategotyModel(
      image: 'assets/images/category/women.png',
      name: 'Women',
      targetScreen: ProductsScreen(
        categoryTitle: 'Women',
        productsList: womenProducts, // 👈 قائمة النساء
      ),
    ),
    CategotyModel(
      image: 'assets/images/category/men.png',
      name: 'Men',
      targetScreen: ProductsScreen(
        categoryTitle: 'Men',
        productsList: menProducts, // 👈 قائمة الرجال
      ),
    ),
    CategotyModel(
      image: 'assets/images/category/kids.png',
      name: 'Kids',
      targetScreen: ProductsScreen(
        categoryTitle: 'Kids',
        productsList: childProducts, // 👈 قائمة الأطفال
      ),
    ),
    CategotyModel(
      image: 'assets/images/category/deal.png',
      name: 'Deals',
      targetScreen: ProductsScreen(
        categoryTitle: 'Deals',
        productsList: menProducts, // أو القائمة الخاصة بالعروض
      ),
    ),
    CategotyModel(
      image: 'assets/images/category/home.png',
      name: 'Home',
      targetScreen: ProductsScreen(
        categoryTitle: 'Home',
        productsList: menProducts, // أو القائمة الخاصة بقسم الـ Home
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Runway',
        leftIcon: IconButton(
          onPressed: () => context,
          icon: SvgPicture.asset('assets/SVG/barOptions.svg'),
        ),
        rightIcon: IconButton(
          onPressed: () => context,
          icon: Icon(Icons.notifications_none_outlined),
        ),
      ),
      body: Column(
        children: [
          Stack(children: [SizedBox(height: 50), const AssetVideoWidget()]),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            top: 0,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white),
              child: Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      'categories',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: BouncingScrollPhysics(),
                      child: Row(
                        children: List.generate(category.length, ((index) {
                          final item = category[index];
                          return Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => item
                                        .targetScreen, // 👈 بياخد الشاشة الجاهزة
                                  ),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(item.image, width: 75),
                                  SizedBox(height: 10),
                                  Text(
                                    item.name,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        })),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
