import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ProductItem extends StatelessWidget {
   ProductItem({super.key , required this.image, required this.name, required this.price,required this.onTap});
final String image;
final String name;
final String price;
Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 200,
                          height: 255,
                          decoration: BoxDecoration(
                            color: Color(0xffECECEC),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Image.asset(image),
                        ),
                        SizedBox(height: 10),
                        Text(
                         name,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                            price,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            // Spacer(),
                            Icon(Icons.favorite_border),
                          ],
                        ),
                      ],
                    ),
                  ),
    );
  }
}