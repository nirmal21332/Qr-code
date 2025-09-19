import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class AppWidget{
  static TextStyle headlineTextstyle( size){
    return GoogleFonts.poppins(
      color: Colors.white,
      fontSize: size,
      fontWeight: FontWeight.w600,
    );
  }
}