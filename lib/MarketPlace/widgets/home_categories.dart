import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';
import 'package:marketplace/MarketPlace/cubit/market_cubit.dart';
import 'package:marketplace/MarketPlace/cubit/market_state.dart';
import 'package:shimmer/shimmer.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key, required this.categories});

  final List<Map<String, dynamic>> categories;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketCubit, MarketState>(
      builder: (context, state) {
        if (state is MarketLoadingState) {
          return Shimmer.fromColors(
            baseColor: AppColors.grey3,
            highlightColor: AppColors.white,
            child: SizedBox(
              height: 113,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                scrollDirection: .horizontal,
                separatorBuilder: (context, index) => SizedBox(width: 16),
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Column(
                    spacing: 12,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: AppColors.white,
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        } else if (state is MarketErrorState) {
          return Center(child: Text(state.error));
        } else if (state is MarketSuccessState) {
        return  SizedBox(
            height: 113,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: .horizontal,
              separatorBuilder: (context, index) => SizedBox(width: 16),
              itemCount: 4,
              itemBuilder: (context, index) {
                return Column(
                  spacing: 12,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.white,
                      backgroundImage: AssetImage(categories[index]['rasm']),
                    ),
                    Text(
                      categories[index]['title'],
                      style: GoogleFonts.mogra(color: AppColors.grey),
                    ),
                  ],
                );
              },
            ),
          );
        }
        return SizedBox();
      },
    );
  }
}
