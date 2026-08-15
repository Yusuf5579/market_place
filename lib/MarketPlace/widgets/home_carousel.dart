import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';
import 'package:marketplace/MarketPlace/cubit/market_cubit.dart';
import 'package:marketplace/MarketPlace/cubit/market_state.dart';
import 'package:shimmer/shimmer.dart';

class HomeCarousel extends StatelessWidget {
  const HomeCarousel({super.key, });

  

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketCubit, MarketState>(
      builder: (context, state) {
        if (state is MarketLoadingState) {
          return Shimmer.fromColors(
            baseColor: AppColors.grey3,
            highlightColor: AppColors.white,
            child: Container(
              margin: .symmetric(horizontal: 35),
              height: 200,
              width: .infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.black,
              ),
            ),
          );
        } else if (state is MarketErrorState) {
          return Center(child: Text(state.error));
        } else if (state is MarketSuccessState) {
          return CarouselSlider.builder(
            itemCount: 3,
            itemBuilder: (context, index, realIndex) {
              return Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: NetworkImage(state.data[index].image),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  height: .infinity,
                  width: .infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.black.withValues(alpha: 0.3),
                  ),
                  padding: .all(20),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Spacer(),
                      Text(
                        state.data[index].title,
                        style: GoogleFonts.mogra(
                          color: AppColors.white,
                          fontWeight: .bold,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        state.data[index].subTitle,
                        style: GoogleFonts.mogra(
                          color: AppColors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: 200,
              autoPlay: true,
              enlargeCenterPage: true,
            ),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
