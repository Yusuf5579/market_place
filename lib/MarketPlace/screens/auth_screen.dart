import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';
import 'package:marketplace/MarketPlace/consts/icons/app_icons.dart';
import 'package:marketplace/MarketPlace/cubit/market_cubit.dart';
import 'package:marketplace/MarketPlace/screens/home_screen.dart';
import 'package:marketplace/MarketPlace/widgets/market_text_field.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController emailCOntroller = TextEditingController();
  final TextEditingController passwordCOntroller = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailCOntroller.dispose();
    passwordCOntroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary4,
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: .infinity,
            child: Padding(
              padding: .symmetric(horizontal: 20),
              child: Column(
                children: [
                  Container(
                    height: 120,
                    width: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage(AppIcons.logo),
                        fit: .cover,
                      ),
                    ),
                  ),
                  Text(
                    'Welcome',
                    style: GoogleFonts.mogra(fontSize: 30, fontWeight: .bold),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Enter your credentials to continue your culinary journey with us',
                    textAlign: .center,
                    style: GoogleFonts.mogra(fontSize: 14),
                  ),
                  SizedBox(height: 40),
                  Container(
                    height: 500,
                    width: .infinity,
                    padding: .all(30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: AppColors.white,
                    ),
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Email Address',
                            style: GoogleFonts.mogra(fontSize: 14),
                          ),
                          SizedBox(height: 5),
                          SizedBox(
                            height: 60,
                            width: .infinity,
                            child: MarketTextField(
                              borderRadius: 20,
                              eye: false,
                              icon: Icon(
                                Icons.email_outlined,
                                color: AppColors.grey,
                              ),
                              hint: 'Email Address',
                              controller: emailCOntroller,
                              type: .emailAddress,
                            ),
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              Text(
                                'Password',
                                style: GoogleFonts.mogra(fontSize: 14),
                              ),
                              Spacer(),
                              Text(
                                'Forgot Password?',
                                style: GoogleFonts.mogra(
                                  fontSize: 14,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          SizedBox(
                            height: 60,
                            width: .infinity,
                            child: MarketTextField(
                              borderRadius: 20,
                              eye: true,
                              icon: Icon(
                                Icons.lock_outline_rounded,
                                color: AppColors.grey,
                              ),
                              hint: 'Password',
                              controller: passwordCOntroller,
                              type: .name,
                            ),
                          ),
                          SizedBox(height: 20),
                          SizedBox(
                            height: 60,
                            width: .infinity,
                            child: ElevatedButton.icon(
                              onPressed: () async {
                                if (formKey.currentState?.validate() ?? false) {
                                await GetStorage().write(
                                  'email',
                                  emailCOntroller.text,
                                );
                                await GetStorage().write(
                                  'password',
                                  passwordCOntroller.text,
                                );
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder:(context) {
                                      return  BlocProvider(create: (context) => MarketCubit(), child: HomeScreen(),);
                                    },
                                  ),
                                );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                padding: .only(left: 20),
                                backgroundColor: AppColors.primary,
                                foregroundColor: AppColors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    20,
                                  ),
                                ),
                              ),
                              iconAlignment: .end,
                              icon: Icon(Icons.arrow_forward, size: 34),
                              label: Text(
                                'Sign In',
                                style: GoogleFonts.mogra(
                                  fontSize: 30,
                                  fontWeight: .bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 40),
                          Row(
                            spacing: 5,
                            children: [
                              Container(
                                height: 2,
                                width: 88,
                                color: AppColors.grey,
                              ),
                              Text(
                                'or continue with',
                                style: GoogleFonts.mogra(color: AppColors.grey),
                              ),
                              Container(
                                height: 2,
                                width: 88,
                                color: AppColors.grey,
                              ),
                            ],
                          ),
                          SizedBox(height: 40),
                          Row(
                            mainAxisAlignment: .center,
                            spacing: 15,
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: AppColors.white,
                                backgroundImage: AssetImage(AppIcons.google),
                              ),
                              CircleAvatar(
                                radius: 30,
                                backgroundImage: AssetImage(AppIcons.facebook),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  RichText(
                    text: TextSpan(
                      text: "Don't have an account?",
                      style: GoogleFonts.mogra(color: AppColors.grey),
                      children: [
                        TextSpan(
                          text: ' Sign Up',
                          style: GoogleFonts.mogra(
                            color: AppColors.primary,
                            fontSize: 25,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
