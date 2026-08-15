import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';
import 'package:marketplace/MarketPlace/consts/icons/app_icons.dart';
import 'package:marketplace/MarketPlace/cubit/market_cubit.dart';
import 'package:marketplace/MarketPlace/widgets/home_body.dart';
import 'package:marketplace/MarketPlace/widgets/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<BottomNavigationBarItem> items = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.search), label: 'search'),
    BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
  ];

  bool search = false;

  int currentPage = 0;
  int currentBottom = 0;

  final PageController controller = PageController();
  @override
  void initState() {
    super.initState();
    search = false;
  context.read<MarketCubit>().getProducts();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary5,
      appBar: AppBar(
        forceMaterialTransparency: true,
        leading: Padding(
          padding: .only(left: 20, top: 10),
          child: CircleAvatar(
            radius: 18,
            backgroundImage: AssetImage(AppIcons.opa),
          ),
        ),
        centerTitle: true,
        title: Padding(
          padding: .only(left: 20, top: 10),

          child: Text(
            "Market Place",
            style: GoogleFonts.mogra(color: AppColors.primary, fontSize: 25),
          ),
        ),
        actions: [
          currentBottom == 0
              ? Padding(
                  padding: .only(right: 20, top: 10),

                  child: IconButton(
                    icon: Icon(Icons.search),
                    onPressed: () {
                      setState(() {
                        search = true;
                      });
                    },
                  ),
                )
              : SizedBox(),
        ],
      ),
      body: PageView.builder(
        physics: NeverScrollableScrollPhysics(),
        controller: controller,
        onPageChanged: (value) {
          currentPage = value;
        },
        itemCount: 2,
        itemBuilder: (context, index) {
          if (currentBottom == 0) {
            return HomeBody(search: search);
          } else if (currentBottom == 2) {
            return ProfileScreen();
          } else {
            return HomeBody(search: search = true);
          }
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedLabelStyle: GoogleFonts.mogra(),
        unselectedLabelStyle: GoogleFonts.mogra(),
        currentIndex: currentBottom,
        onTap: (value) {
          if (value == 0) {
            controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOutCubic,
            );
            setState(() {
              currentBottom = value;
            });
          } else if (value == 2) {
            controller.previousPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOutCubic,
            );
            setState(() {
              currentBottom = value;
            });
          }

          if (value == 1) {
            setState(() {
              search = true;
              currentBottom = value;
            });
          }
        },
        items: items,
      ),
    );
  }
}
