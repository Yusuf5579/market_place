import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';
import 'package:marketplace/MarketPlace/consts/icons/app_icons.dart';
import 'package:marketplace/MarketPlace/screens/auth_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  List<Map<String, dynamic>> pages = [
    {
      'rasm': AppIcons.vega,
      'title': 'Fresh Groceries Delivered',
      'sub':
          'Shop from your favorite local markets and get fresh produce delivered to your doorstep in minutes.',
    },
    {
      'rasm': AppIcons.vega2,
      'title': 'Real-Time Delivery Tracking',
      'sub':
          'Follow your order every step of the way and receive fresh groceries exactly when you need them.',
    },
    {
      'rasm': AppIcons.vega3,
      'title': 'Safe Payments, Every Time',
      'sub':
          'Your payment information is protected with advanced security for worry-free shopping.',
    },
  ];
  final PageController controller = PageController();
  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: .infinity,
        width: .infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: .topCenter,
            end: .bottomCenter,
            colors: [
              AppColors.white,
              AppColors.primary3,
              AppColors.primary3,
              AppColors.white,
              AppColors.white,
              AppColors.white,
            ],
          ),
        ),
        child: Column(
          mainAxisSize: .min,
          children: [
            Expanded(
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    currentPage = value;
                  });
                },
                itemCount: pages.length,
                controller: controller,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: .center,
                    children: [
                      Container(
                        margin: .only(top: 100),
                        height: 350,
                        width: 350,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.black.withValues(alpha: 0.2),
                              blurRadius: 10,
                              spreadRadius: 5,
                              offset: Offset(3, 3),
                            ),
                          ],
                        ),
                        alignment: .center,
                        child: Container(
                          height: 320,
                          width: 320,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            image: DecorationImage(
                              image: AssetImage(pages[index]['rasm']),
                              fit: .cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 100),
                      Text(
                        pages[index]['title'],
                        style: GoogleFonts.mogra(
                          fontSize: 26,
                          fontWeight: .bold,
                        ),
                      ),
                      SizedBox(
                        height: 100,
                        width: 350,
                        child: Text(
                          pages[index]['sub'],
                          style: GoogleFonts.mogra(fontSize: 14),
                          textAlign: .center,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: .center,
              children: [
                ...List.generate(3, (index) {
                  return index == currentPage
                      ? Padding(
                          padding: .symmetric(horizontal: 5),
                          child: CircleAvatar(
                            radius: 5,
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.primary,
                          ),
                        )
                      : Padding(
                          padding: .symmetric(horizontal: 5),
                          child: CircleAvatar(
                            radius: 5,
                            backgroundColor: const Color.fromARGB(
                              255,
                              225,
                              224,
                              224,
                            ),
                            foregroundColor: const Color.fromARGB(
                              255,
                              225,
                              224,
                              224,
                            ),
                          ),
                        );
                }),
              ],
            ),
            SizedBox(height: 30),
            Padding(
              padding: .symmetric(horizontal: 20),
              child: SizedBox(
                height: 60,
                width: .infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    currentPage == pages.length - 1
                        ? Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AuthScreen(),
                            ),
                          )
                        : controller.nextPage(
                            duration: Duration(milliseconds: 200),
                            curve: Curves.linear,
                          );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: .only(left: 20),
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(20),
                    ),
                  ),
                  iconAlignment: .end,
                  icon: Icon(
                    currentPage == pages.length - 1
                        ? Icons.shopping_bag_rounded
                        : Icons.arrow_forward,
                    size: 34,
                  ),
                  label: Text(
                    currentPage == pages.length - 1 ? 'start shopping' : 'next',
                    style: GoogleFonts.mogra(fontSize: 30, fontWeight: .bold),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: .symmetric(horizontal: 20),
              child: SizedBox(
                height: 60,
                width: .infinity,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => AuthScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(20),
                    ),
                  ),
                  child: Text(
                    'skip',
                    style: GoogleFonts.mogra(fontSize: 25, fontWeight: .bold),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
