import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';
import 'package:marketplace/MarketPlace/consts/icons/app_icons.dart';
import 'package:marketplace/MarketPlace/cubit/market_cubit.dart';
import 'package:marketplace/MarketPlace/cubit/market_state.dart'
    show MarketState, MarketLoadingState, MarketErrorState, MarketSuccessState;
import 'package:marketplace/MarketPlace/screens/details_screen.dart';
import 'package:shimmer/shimmer.dart';

class HomeWraps extends StatelessWidget {
  const HomeWraps({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketCubit, MarketState>(
      builder: (context, state) {
        if (state is MarketLoadingState) {
          return Shimmer.fromColors(
            baseColor: AppColors.grey3,
            highlightColor: AppColors.white,
            child: Row(
              mainAxisAlignment: .center,
              spacing: 10,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  spacing: 4,
                  children: [
                    Container(
                      height: 284,
                      width: 169,
                      decoration: BoxDecoration(
                        color: AppColors.black,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: .start,
                  spacing: 4,
                  children: [
                    Container(
                      height: 284,
                      width: 169,
                      decoration: BoxDecoration(
                        color: AppColors.black,

                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        } else if (state is MarketErrorState) {
          return Center(child: Text(state.error));
        } else if (state is MarketSuccessState) {
          return GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: .61,
            ),
            itemCount: 4,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(image: state.data[index + 3].image, title: state.data[index + 3].title, price: state.data[index + 3].price, subTitle:  state.data[index + 3].subTitle,), ));
                },
                child: Container(
                  height: 284,
                  width: 169,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: .start,
                    spacing: 4,
                    children: [
                      Container(
                        height: 145,
                        width: 145,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                            image: NetworkImage(state.data[index + 3].image),
                            fit: .cover,
                          ),
                        ),
                      ),
                      Text(
                        state.data[index + 3].title,
                        style: GoogleFonts.mogra(fontSize: 14),
                      ),
                      Text(
                        state.data[index + 3].subTitle,
                        style: GoogleFonts.mogra(fontSize: 12),
                      ),
                      Row(
                        children: [
                          Text(
                            state.data[index + 3].price.toString(),
                            style: GoogleFonts.mogra(
                              fontSize: 14,
                              color: AppColors.primary,
                            ),
                          ),
                          Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset(AppIcons.plus),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
