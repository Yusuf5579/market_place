import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketplace/MarketPlace/consts/colors/app_colors.dart';

class MarketTextField extends StatefulWidget {
 const MarketTextField({
    super.key,
    required this.hint,
    required this.controller,
    required this.type,
    required this.icon,
    required this.eye, 
    required this.borderRadius,
  });
  final String hint;
  final Icon icon;
  final bool eye;
  final TextInputType type;
  final double borderRadius;
  final TextEditingController controller;

  @override
  State<MarketTextField> createState() => _MarketTextFieldState();
}

class _MarketTextFieldState extends State<MarketTextField> {
  bool obstcure = true;


  
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value!.isEmpty) {
          return 'please fill the field';
        } else if (value.length <= 8) {
          return 'words should be more than 8';
        } else {
          return null;
        }
      },
      keyboardType: widget.type,
      controller: widget.controller,
      obscureText: widget.eye == true ? obstcure : false,
      decoration: InputDecoration(
        contentPadding: .symmetric(vertical: 20),
        hintStyle: GoogleFonts.mogra(color: AppColors.grey),
        hintText: widget.hint,
        prefixIcon: widget.icon,
        suffixIcon: widget.eye
            ? IconButton(
                onPressed: () {
                  setState(() {
                    obstcure = !obstcure;
                  });
                },
                icon: obstcure
                    ? Icon(CupertinoIcons.eye, color: AppColors.grey)
                    : Icon(CupertinoIcons.eye_slash, color: AppColors.grey),
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: AppColors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: AppColors.grey),
        ),
        focusedErrorBorder:  OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: Colors.red),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
