import 'package:flutter/material.dart';
import 'package:flutter_mercadolivre_gui/view/intro_page.dart'; 

void main() {
  runApp(MaterialApp(

    home: IntroPage(), 
    debugShowCheckedModeBanner: false,
    theme: ThemeData(

      primaryColor: const Color(0xFFFFF159),
      useMaterial3: true, 
    ),
  ));
}