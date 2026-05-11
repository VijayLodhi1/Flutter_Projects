import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryText extends StatelessWidget {
  final String text;

  const CategoryText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text ,
      textAlign: TextAlign.center,
      style: GoogleFonts.hindSiliguri(
        fontSize: 20 ,
      ),
    );
  }
}

class ServicesText extends StatelessWidget {
  final String text;
  final double fontSize;

  const ServicesText({super.key, required this.text, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(
      text ,
      style: GoogleFonts.playfairDisplay(
        fontSize: fontSize ,
      ),
    );
  }
}
