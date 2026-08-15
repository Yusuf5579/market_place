import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.subTitle,
  });
  final String subTitle;
  final String image;
  final String title;
  final double price;
  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  double changingPrice = 1;
  bool readMoreForm = false;
  int quantity = 1;
  String readMore =
      'Fresh, carefully selected, and packed with natural nutrients. Sourced from trusted farms to ensure premium quality, great taste, and everyday freshness.';
  bool favorite = false;
  @override
  void initState() {
    super.initState();
    changingPrice = widget.price;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary5,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 300,
              width: .infinity,
              alignment: .topCenter,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.image),
                  fit: .cover,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              padding: .symmetric(horizontal: 20, vertical: 50),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.black,
                    ),
                    icon: Icon(Icons.arrow_back_ios_new),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        favorite = !favorite;
                      });
                    },
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.primary,
                    ),
                    icon: Icon(
                      favorite == true ? Icons.favorite : Icons.favorite_border,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 410,
              width: .infinity,
              margin: .symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              padding: .all(20),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.title,
                        style: GoogleFonts.mogra(
                          fontSize: 25,
                          fontWeight: .bold,
                        ),
                      ),
                      Spacer(),
                      Container(
                        height: 20,
                        width: 50,
                        alignment: .center,
                        decoration: BoxDecoration(
                          color: AppColors.green,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          'fresh',
                          style: GoogleFonts.mogra(
                            fontSize: 10,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
                    height: 20,
                    width: 70,
                    alignment: .center,
                    decoration: BoxDecoration(
                      color: AppColors.primary4,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      'High Quality',
                      style: GoogleFonts.mogra(
                        fontSize: 10,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amberAccent, size: 16),
                      Icon(Icons.star, color: Colors.amberAccent, size: 16),
                      Icon(Icons.star, color: Colors.amberAccent, size: 16),
                      Icon(Icons.star, color: Colors.amberAccent, size: 16),
                      Icon(Icons.star, color: Colors.amberAccent, size: 16),
                      SizedBox(width: 5),
                      Text(
                        '5.0',
                        style: GoogleFonts.mogra(
                          fontSize: 10,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    '\$${widget.price}',
                    style: GoogleFonts.mogra(
                      fontSize: 25,
                      fontWeight: .bold,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(color: AppColors.primary3),
                  SizedBox(height: 15),
                  Text(
                    readMoreForm == false ? widget.subTitle : readMore,
                    style: GoogleFonts.mogra(
                      fontSize: 12,
                      color: AppColors.black,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        readMoreForm = !readMoreForm;
                      });
                    },
                    style: TextButton.styleFrom(fixedSize: Size(110, 20)),
                    child: Row(
                      children: [
                        Text(
                          readMoreForm == false ? 'Read more' : 'Read Less',
                          style: GoogleFonts.mogra(
                            fontSize: 12,
                            color: AppColors.primary,
                          ),
                        ),
                        Icon(
                          readMoreForm == false
                              ? Icons.keyboard_arrow_down
                              : Icons.keyboard_arrow_up,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  Card(
                    child: Container(
                      height: 50,
                      width: .infinity,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: .all(10),
                      alignment: .centerLeft,
                      child: Row(
                        spacing: 40,
                        children: [
                          Text(
                            'Quantity',
                            style: GoogleFonts.mogra(
                              fontWeight: .bold,
                              fontSize: 12,
                              color: AppColors.black,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              if (quantity > 1) {
                                setState(() {
                                  quantity--;
                                  changingPrice = changingPrice - widget.price;
                                });
                              }
                            },
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.primary4,
                              foregroundColor: AppColors.primary,
                              fixedSize: Size(20, 20),
                            ),
                            icon: Icon(Icons.remove, size: 15),
                          ),
                          Text(
                            quantity.toString(),
                            style: GoogleFonts.mogra(
                              fontWeight: .bold,
                              fontSize: 16,
                              color: AppColors.black,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                quantity++;
                                changingPrice = changingPrice + widget.price;
                              });
                            },
                            style: IconButton.styleFrom(
                              fixedSize: Size(20, 20),
                              backgroundColor: AppColors.primary4,
                              foregroundColor: AppColors.primary,
                            ),
                            icon: Icon(Icons.add, size: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Container(
        height: 70,
        width: .infinity,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        margin: .only(left: 33),
        padding: .symmetric(horizontal: 15, vertical: 10),
        child: Row(
          children: [
            Column(
              children: [
                Text(
                  'Total Price',
                  style: GoogleFonts.mogra(fontSize: 10, color: AppColors.grey),
                ),

                Text(
                  changingPrice.toString().length > 5
                      ? "\$${changingPrice.toString().substring(0, 5)}"
                      : '\$$changingPrice',
                  style: GoogleFonts.mogra(
                    fontSize: 25,
                    fontWeight: .bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            Spacer(),
            SizedBox(
              height: 50,
              width: 200,
              child: ElevatedButton(
                onPressed: () {},

                style: ElevatedButton.styleFrom(
                  alignment: .center,
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                ),
                child: Row(
                  spacing: 10,
                  children: [
                    Icon(CupertinoIcons.shopping_cart, color: AppColors.white),
                    Text(
                      'Add to Cart',
                      style: GoogleFonts.mogra(
                        fontSize: 14,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
