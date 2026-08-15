import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:marketplace/MarketPlace/screens/splash_screen.dart';
void main() async {
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Market place',
      theme: ThemeData(
        colorScheme: ColorScheme.light()
      ),
      home:SplashScreen(
      )
    );
  }
}

