import 'package:b2b_app_frontend/screens/home_page.dart';
import 'package:b2b_app_frontend/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import this


class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryLight, // Solid #FB8583
      body: Stack(
        children: [
          // Branding Header
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Image.asset('assets/logo_white.png', height: 120, color: Colors.white),
                // Branding keeps the bold logo style
                const Text(
                  'RIDER',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                  ),
                ),
                const Text(
                  'Welcome back',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),

          // Input Form
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.62,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 35),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Applied Work Sans here
                    Text(
                      'Sign in',
                      style: GoogleFonts.workSans(
                        fontSize: 28,
                        fontWeight: FontWeight.w700, // Bold Work Sans
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enter your credentials to access your account',
                      style: GoogleFonts.workSans(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 35),

                    _buildTextField(hint: 'Company ID'),
                    const SizedBox(height: 20),
                    _buildTextField(hint: 'Email or Phone'),
                    const SizedBox(height: 20),
                    _buildTextField(
                      hint: 'Password',
                      isPassword: true,
                      suffixIcon: Icons.visibility_outlined,
                    ),

                    const SizedBox(height: 40),

                    // Sign In Button with Work Sans
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const HomePage()),
                        );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary, // #FF4E4E
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'Sign in',
                          style: GoogleFonts.workSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({required String hint, bool isPassword = false, IconData? suffixIcon}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        obscureText: isPassword,
        style: GoogleFonts.workSans(), // Inputs also use Work Sans
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.workSans(color: Colors.grey, fontSize: 15),
          suffixIcon: suffixIcon != null ? Icon(suffixIcon, color: Colors.grey, size: 22) : null,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}