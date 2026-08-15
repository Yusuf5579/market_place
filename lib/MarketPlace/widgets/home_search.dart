import 'package:flutter/material.dart';
import 'package:marketplace/MarketPlace/widgets/market_text_field.dart';

class HomeSearch extends StatelessWidget {
  const HomeSearch({
    super.key,
    required this.search,
  });

  final bool search;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        if (search == true) {
          return Padding(
            padding: .symmetric(horizontal: 20, vertical: 20),
            child: MarketTextField(
              hint: 'Search fresh groceries...',
              controller: TextEditingController(),
              type: .multiline,
              icon: Icon(Icons.search),
              eye: false,
              borderRadius: 30,
            ),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
