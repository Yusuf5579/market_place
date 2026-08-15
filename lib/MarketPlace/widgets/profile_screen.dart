import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';
import 'package:marketplace/MarketPlace/consts/icons/app_icons.dart';
import 'package:marketplace/MarketPlace/screens/auth_screen.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

   List<Map<String, dynamic>> folders = [
    {
      'image': AppIcons.person,
      'title': 'Account Settings',
      'sub': 'Personal info, email, and phone',
    },
    {
      'image': AppIcons.notification,
      'title': 'Notifications',
      'sub': 'Manage alerts and messages',
    },
    {
      'image': AppIcons.payment,
      'title': 'Payment Methods',
      'sub': 'Cards, wallets, and credits',
    },
    {
      'image': AppIcons.security,
      'title': 'Privacy & Security',
      'sub': 'Passwords and data usage',
    },
    {
      'image': AppIcons.support,
      'title': 'Help Center',
      'sub': 'Support, FAQs, and contact',
    },
    {
      'image': AppIcons.exit,
      'title': 'Logout',
      'sub': 'Sign out of your session',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          SizedBox(height: 40),
          Text('Settings', style: GoogleFonts.mogra(fontSize: 18)),
          Text(
            'Manage your account preferences and security',
            style: GoogleFonts.mogra(fontSize: 16, color: AppColors.grey2),
          ),
          SizedBox(height: 40),
          SizedBox(
            height: 550,
            child: ListView.separated(
              itemCount: folders.length,
              separatorBuilder: (context, index) => SizedBox(height: 12),
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    onTap: () async {
                      if (index == 5) {
                        GetStorage().erase();
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => AuthScreen()),
                        );
                      }
                    },
                    leading: Image(image: AssetImage(folders[index]['image'])),
                    title: Text(
                      folders[index]['title'],
                      style: GoogleFonts.mogra(
                        fontSize: 16,
                        color: index == folders.length - 1
                            ? AppColors.red
                            : AppColors.black,
                      ),
                    ),
                    subtitle: Text(
                      folders[index]['sub'],
                      style: GoogleFonts.mogra(
                        fontSize: 12,
                        color: index == folders.length - 1
                            ? AppColors.red
                            : AppColors.grey2,
                      ),
                    ),
                    trailing: Icon(
                      CupertinoIcons.forward,
                      color: AppColors.grey,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
