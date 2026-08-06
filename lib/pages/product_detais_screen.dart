// import 'package:fashion/models/product_model.dart';
import 'package:fashion/models/product_model.dart';
// import 'package:fashion/pages/products_screen.dart';
import 'package:fashion/pages/home.dart';
// import 'package:fashion/products/products_details.dart';
import 'package:fashion/widgets/app_bar.dart';
import 'package:fashion/widgets/filter_container.dart';
// import 'package:fashion/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ignore: must_be_immutable
class ProductDetailsScreen extends StatefulWidget {
  ProductDetailsScreen({
    this.menProducts,
    this.image,
    this.name,
    this.price,
    super.key,
  });
  final String? image, name, price;
  List<ProductModel>? menProducts;
  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
      title: widget.name ?? '', // 👈 أو أي عنوان تحبه
        leftIcon: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context), // 👈 يرجع للشاشة السابقة بشكل طبيعي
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
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          CategotrFilter(),
          Positioned.fill(
            child: Image.asset(
              widget.image.toString(),
              // "assets/images/models/model1.png",
              fit: BoxFit.scaleDown,
            ),
          ),

          DraggableScrollableSheet(
            initialChildSize: 0.25,
            minChildSize: 0.15,
            maxChildSize: 0.85,
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20.0),
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    Text(
                      widget.name.toString(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    //price and like
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.price.toString(),
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: const [
                            Icon(Icons.favorite_border),
                            SizedBox(width: 4),
                            Text('450'),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    //(ADD TO BAG)
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'ADD TO BAG',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    //more information
                    const ListTile(
                      leading: Icon(Icons.local_shipping_outlined),
                      title: Text('Free delivery'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.keyboard_return),
                      title: Text('Free return'),
                    ),
                    const Divider(),
                    const Text(
                      'About product',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'This is a premium tailored fit shirt made with high-quality cotton materials. Perfect for formal and semi-formal occasions.',
                      style: TextStyle(color: Colors.grey),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'You might also like',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (context) =>  ProductsScreen(categoryTitle:'zeyad',productsList: []),
                            //   ),
                            // );
                          },
                          child: const Text(
                            'View all',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 280, // ارتفاع ثابت للقائمة الأفقية
                      child: ListView.builder(
                        scrollDirection:
                            Axis.horizontal, // يجعل التمرير أفقياً بالجنب
                        physics: const BouncingScrollPhysics(),
                        itemCount: widget.menProducts?.length ?? 0, // قائمة المنتجات عندك
                        itemBuilder: (context, index) {
                          final item = widget.menProducts![index];
                          return Container(
                            width: 160, // عرض كارت المنتج
                            margin: const EdgeInsets.only(right: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 200,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF2F2F2),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      item.image,
                                      fit: BoxFit.scaleDown,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                // اسم المنتج
                                Text(
                                  item.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                // السعر وزر الإعجاب
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      item.price, // أو item.price حسب نوع المتغير عندك
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        // إضافة/حذف من المفضلات
                                      },
                                      child: const Icon(
                                        Icons.favorite_border,
                                        size: 20,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
