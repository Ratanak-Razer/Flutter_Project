import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'package:strike_badminton_shop/screens/Register.dart';
import 'package:strike_badminton_shop/screens/login.dart';
class screen4 extends StatelessWidget {
  const screen4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //extendBodyBehindAppBar: true,

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/img/background.jpg"), // Your background
            fit: BoxFit.cover,
          ),
        ),
        // ImageFiltered or BackdropFilter is used here
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0), // Adjust blur intensity
          child: Container(
            // Optional: Add a subtle dark or light tint to help text pop
            color: Colors.black.withOpacity(0.1),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 100),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min, // Keeps the column from taking full screen height
                        children: [
                          // 1. Your Logo Image
                          Image.asset(
                            'assets/img/logo.png', // Ensure path is correct in pubspec.yaml
                            width: 150, // Increased from 80
                            height: 150, // Increased from 80
                            fit: BoxFit.contain, // Ensures the whole logo fits inside these dimensions
                          ),
                         // const SizedBox(height: 10), // Space between logo and text

                          // 2. Your Extra Thick Text (The Stack)
                          Stack(
                            children: [
                              // Background stroke layer (makes it look thicker than w900)
                              Text(
                                "WELCOME TO\nSTRIKE BADMINTON",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.nunito(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w900,
                                  foreground: Paint()
                                    ..style = PaintingStyle.stroke
                                    ..strokeWidth = 3.0 // Thickness of the "extra" weight
                                    ..color = Colors.black,
                                ),
                              ),
                              // Main text layer
                              Text(
                                "WELCOME TO\nSTRIKE BADMINTON",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.nunito(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Exploring, Gaining, Shopping, or just searching. Tap below to get started!",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                          const SizedBox(height: 120),
                          SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                elevation: 2,
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ModernRegisScreen()),

                                );},
                              child: const Text(
                                "Register",
                                style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueAccent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                elevation: 2,
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ModernLoginScreen()),

                                );},
                              child: const Text(
                                "Login",
                                style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
