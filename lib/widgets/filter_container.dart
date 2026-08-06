import 'package:flutter/material.dart';

class CategotrFilter extends StatefulWidget {
  const CategotrFilter({super.key});

  @override
  State<CategotrFilter> createState() => _CategotrFilterState();
}

class _CategotrFilterState extends State<CategotrFilter> {
  @override
  Widget build(BuildContext context) {
    return Container(
            padding: EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(width: 1, color: Colors.black12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Text(
                    'Sort by',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.unfold_more),
                  Spacer(),
                  Icon(Icons.tune),
                  SizedBox(width: 7),
                  Text(
                    'Filter',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(width: 15),
                  Icon(Icons.grid_view_rounded),
                  SizedBox(width: 15),
                  Icon(Icons.people_outline),
                ],
              ),
            ),
          );
  }
}