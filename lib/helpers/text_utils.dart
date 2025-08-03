// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextUtils extends StatelessWidget {
  TextUtils({Key? key, required this.size, required this.color, this.textDecoration = TextDecoration.none, required this.weight, this.textAlign = TextAlign.center, required this.text, this.textOverflow = TextOverflow.ellipsis, this.maxLine}) : super(key: key);

  final double size;
  final Color color;
  final String text;
  final TextOverflow textOverflow;
  final FontWeight weight;
  final TextAlign textAlign;
  final int? maxLine;

  TextDecoration? textDecoration;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLine ?? 3,
      textAlign: textAlign,
      style: GoogleFonts.dmSans(fontSize: size, fontWeight: weight, color: color, decoration: textDecoration),
    );
  }
}
