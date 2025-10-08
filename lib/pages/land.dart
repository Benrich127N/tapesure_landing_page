import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Land extends StatelessWidget {
  const Land({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Image
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/land3.png'),
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
          ),

          // Dark overlay for contrast
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black.withOpacity(0.3),
          ),

          // Main Content
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.05,
              vertical: size.height * 0.06,
            ),
            child: Stack(
              children: [
                // Top Left Text
                Positioned(
                  top: 0,
                  left: 0,
                  child: Text(
                    "Couture Odyssey",
                    style: GoogleFonts.poppins(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1,
                    ),
                  ),
                ),

                // Big Title
                Positioned(
                  bottom: size.height * 0.1,
                  left: 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "27",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: size.width * 0.12,
                          fontWeight: FontWeight.w900,
                          height: 0.9,
                        ),
                      ),
                      Text(
                        "Tapesure",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: size.width * 0.12,
                          fontWeight: FontWeight.w900,
                          height: 0.9,
                        ),
                      ),
                    ],
                  ),
                ),

                // Date Section
                Positioned(
                  right: 0,
                  bottom: size.height * 0.15,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Book your ticket now.",
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "21 June — 2025",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                // Top Right Menu
                Positioned(
                  top: 0,
                  right: 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "New Arrivals\nand our Bestsellers",
                        textAlign: TextAlign.right,
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Next up\nEchoes of Elegance\nElise Fournier",
                        textAlign: TextAlign.right,
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "New Stores\nNew York\nParis\nAmsterdam",
                        textAlign: TextAlign.right,
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),

                // Bottom Footer Texts
                Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _footerText("Press & Media"),
                      _footerText("Newsletter Signup"),
                      _footerText("Store Locator"),
                      _footerText("Privacy Policy"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _footerText(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        color: Colors.white.withOpacity(0.7),
        fontSize: 11,
        fontWeight: FontWeight.w300,
      ),
    );
  }
}
