import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyle {
  static TextStyle blackBold24 = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );
  static TextStyle blackReg14 = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );
  static TextStyle whiteBold19 = GoogleFonts.inter(
    fontSize: 19,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static TextStyle whiteReg14 = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Colors.white,
  );
  static TextStyle blueReg14 = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Colors.blue.shade900,
  );
    static TextStyle primaryReg14 = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Color(0xFFAB94FF),
    //fromARGB(255, 79, 70, 111)
  );
}