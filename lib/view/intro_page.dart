import 'package:flutter/material.dart';
import 'package:flutter_mercadolivre_gui/view/home_page.dart'; 

class IntroPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF159), 
      body: SafeArea( 
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            children: [
              
              
              const Spacer(flex: 1), 
              Image.asset(
                "assets/images/logo.png",
                height: 100, 
                fit: BoxFit.contain,
              ),

              
              const Spacer(flex: 3), 

              
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context, 
                      MaterialPageRoute(builder: (context) => HomePage())
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D3277), 
                    foregroundColor: Colors.white, 
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    "Entrar",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              
              const Spacer(flex: 3), 

              
              Container(
                height: 180, 
                width: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.5), 
                ),
                child: ClipOval(
                  child: Image.asset(
                    "assets/images/intro.gif",
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const Spacer(flex: 1), 
            ],
          ),
        ),
      ),
    );
  }
}