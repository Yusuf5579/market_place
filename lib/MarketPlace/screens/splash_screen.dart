

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';
import 'package:marketplace/MarketPlace/consts/icons/app_icons.dart';
import 'package:marketplace/MarketPlace/cubit/market_cubit.dart';
import 'package:marketplace/MarketPlace/screens/home_screen.dart';
import 'package:marketplace/MarketPlace/screens/onBoarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
   
    late AnimationController controller;
@override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this, duration: Duration(seconds: 8))..forward();
    Future.delayed(Duration(seconds: 6)).then((value) {
      GetStorage().read('email') != null ? 
      Navigator.pushReplacement(context, MaterialPageRoute( builder:(context) {
                                      return  BlocProvider(create: (context) => MarketCubit(), child: HomeScreen(),);
                                    },)):
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OnboardingScreen(),));
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: .infinity,
        width: .infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: .topLeft,
            end: .bottomRight,
            colors: [AppColors.primary, AppColors.primary2],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
                SizedBox(height: 200,),
              LottieBuilder.asset(AppIcons.bag, height: 300, width: 300, controller: controller,),
              Text('Market Place', style: GoogleFonts.mogra(fontSize: 34, color: AppColors.white, fontWeight: .bold),),
              Text('Premium Quality Delivered', style: GoogleFonts.mogra(fontSize: 14, color: AppColors.white),),
              SizedBox(height: 200,),
              LottieBuilder.asset(AppIcons.loading,height: 60, width: 60,),
              Text('Sustainable • Local • Fresh', style: GoogleFonts.mogra(fontSize: 14, color: AppColors.white),),

            ],
          ),
        ),
      ),
    );
  }
}
