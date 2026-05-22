
import 'package:flutter/material.dart';

import 'login_page.dart'; // Import your login page to link it

class LanguageSelectionPage extends StatelessWidget {
  const LanguageSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 200),
            // Logo and Branding
            Image.asset(
              'assets/logo.png', 
              height: 200,
            ),
            const SizedBox(height: 10),
           // Pushes the card to the bottom area

            // The Language Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 40.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 25,
                      spreadRadius: 1,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 22.0),
                      child: Text(
                        'Select your language',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
                    
                    _buildLanguageItem(context, 'English'),
                    const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
                    
                    _buildLanguageItem(context, 'සිංහල'),
                    const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
                    
                    _buildLanguageItem(context, 'தமிழ்'),
                    
                    const SizedBox(height: 10), // Small padding at the bottom
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildLanguageItem(BuildContext context, String label) {
  return InkWell(
    onTap: () {
      try {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      } catch (e) {
        print("Navigation Error: $e");
      }
    },
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 22.0),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    ),
  );
}
}