// import 'package:fashion/models/product_model.dart';
import 'package:fashion/models/product_model.dart';
import 'package:fashion/pages/home.dart';
import 'package:fashion/pages/product_detais_screen.dart';
// import 'package:fashion/pages/product_detais_screen.dart';
// import 'package:fashion/products/products_details.dart';
import 'package:fashion/widgets/app_bar.dart';
import 'package:fashion/widgets/filter_container.dart';
import 'package:fashion/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductsScreen extends StatefulWidget {
  final String categoryTitle; // 👈 1. اسم القسم (Men, Women, Kids, ...)
  final List<ProductModel> productsList;
  const ProductsScreen({super.key ,required this.categoryTitle,
    required this.productsList,});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: widget.categoryTitle, // 👈 استخدمنا اسم القسم هنا ديناميكياً!
        leftIcon: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        rightIcon: IconButton(
          icon: SvgPicture.asset('assets/SVG/bag.svg'),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const Home()),
              (route) => false, // Clears all previous routes from stack
            );
          },
        ),
      ),
      body: Column(
        children: [
          CategotrFilter(),
          Expanded(
            child: GridView.builder(
              itemCount: widget.productsList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 3,
                childAspectRatio: 1 / 1.8,
              ),
              itemBuilder: (context, index) {
                final item = widget.productsList[index];
                return ProductItem(
                  image: item.image,
                  name: item.name,
                  price: item.price,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: ((context) => ProductDetailsScreen(image : item.image,name:item.name ,price: item.price,))),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
