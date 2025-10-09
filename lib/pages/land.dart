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

          // Dark overlay
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black.withOpacity(0.45),
          ),

          // Main content
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.05,
              vertical: size.height * 0.06,
            ),
            child: Stack(
              children: [
                // Top Left Title
                Positioned(
                  top: 0,
                  left: 0,
                  child: Text(
                    "Couture Odyssey",
                    style: GoogleFonts.libreBaskerville(
                      color: Colors.white.withValues(),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1,
                    ),
                  ),
                ),

                // Hero Center Section — Join Waitlist
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "'' Drapery",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.libreBaskerville(
                          color: Colors.white,
                          fontSize: size.width * 0.13,
                          fontWeight: FontWeight.w900,
                          height: 0.95,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        "Join the waitlist to get early access",
                        style: GoogleFonts.libreBaskerville(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Email input + button
                      SizedBox(
                        width: size.width > 600 ? 450 : size.width * 0.85,
                        child: Row(
                          children: [
                            // Email TextField
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.4),
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: TextField(
                                  style: const TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Enter your email",
                                    hintStyle: TextStyle(
                                      color: Colors.white.withOpacity(0.7),
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),

                            // Join Button
                            Container(
                              height: 48,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                "Join Waitlist",
                                style: GoogleFonts.libreBaskerville(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Date section (bottom-right)
                Positioned(
                  right: 0,
                  bottom: size.height * 0.12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Book your ticket now.",
                        style: GoogleFonts.libreBaskerville(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "21 June — 2025",
                        style: GoogleFonts.libreBaskerville(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                // Top right text blocks
                Positioned(
                  top: 0,
                  right: 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _rightBlock("Always Deliver on time"),
                      const SizedBox(height: 12),
                      _rightBlock(
                        "Next up\nEchoes of Elegance\nElise Fournier",
                      ),
                      const SizedBox(height: 12),
                      _rightBlock("Show up prepared"),
                    ],
                  ),
                ),

                // Bottom footer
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
      style: GoogleFonts.libreBaskerville(
        color: Colors.white.withOpacity(0.7),
        fontSize: 11,
        fontWeight: FontWeight.w300,
      ),
    );
  }

  Widget _rightBlock(String text) {
    return Text(
      text,
      textAlign: TextAlign.right,
      style: GoogleFonts.libreBaskerville(
        color: Colors.white.withOpacity(0.85),
        fontSize: 12,
        fontWeight: FontWeight.w300,
      ),
    );
  }
}
