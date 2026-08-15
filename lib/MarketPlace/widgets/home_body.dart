import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';
import 'package:marketplace/MarketPlace/consts/icons/app_icons.dart';
import 'package:marketplace/MarketPlace/widgets/home_carousel.dart';
import 'package:marketplace/MarketPlace/widgets/home_categories.dart';
import 'package:marketplace/MarketPlace/widgets/home_search.dart';
import 'package:marketplace/MarketPlace/widgets/home_wraps.dart';

class HomeBody extends StatelessWidget {
  HomeBody({
    super.key,
    required this.search,
  });

  final bool search;
   
  List<Map<String, dynamic>> categories = [
    {'rasm': AppIcons.fruits, 'title': 'Fruits'},
    {'rasm': AppIcons.vegetables, 'title': 'Vegetables'},
    {'rasm': AppIcons.diary, 'title': 'Diary'},
    {'rasm': AppIcons.meat, 'title': 'Meat'},
  ];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          HomeSearch(search: search),
          SizedBox(height: 20),
    
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Text(
                  'Shop by Category',
                  style: GoogleFonts.mogra(
                    color: AppColors.black,
                    fontSize: 18,
                  ),
                ),
                Spacer(),
                Text(
                  'View All',
                  style: GoogleFonts.mogra(
                    color: AppColors.primary,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          HomeCategories(categories: categories),
          SizedBox(height: 20),
          HomeCarousel(),
          SizedBox(height: 40),
          Padding(
            padding: .symmetric(horizontal: 20),
            child: Text(
              'Featured Items',
              style: GoogleFonts.mogra(fontSize: 18),
            ),
          ),
          SizedBox(
            height: 600,
            width: .infinity,
            child: Padding(
              padding: .symmetric(horizontal: 25),
              child: Center(
                child: HomeWraps()
              )
            ),
          ),
          SizedBox( height: 50,)
        ],
      ),
    );
  }
}
