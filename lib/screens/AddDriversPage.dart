import 'package:b2b_app_frontend/theme/app_colors.dart';
import 'package:b2b_app_frontend/widgets/circle_decoration.dart';
import 'package:flutter/material.dart';

class AddDriversPage extends StatefulWidget {
  const AddDriversPage({super.key});

  @override
  State<AddDriversPage> createState() => _AddDriversPageState();
}

class _AddDriversPageState extends State<AddDriversPage> {
  // Controllers for text inputs
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _licenseController = TextEditingController();
  final TextEditingController _vehicleController = TextEditingController();

  // Logic to determine if the form is fully filled
  bool get _isFormValid {
    return _nameController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty &&
        _licenseController.text.isNotEmpty &&
        _vehicleController.text.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Branding circles
          const TopLeftCircles(isLogo: true),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  
                  // Header: Back Arrow and Title aligned right
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 0, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_circle_left_outlined, 
                            size: 32, 
                            color: Colors.black
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Add Drivers',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            color: Colors.black,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Form Fields based on image
                  _buildInputField('Full Name', 'Alex De Silva', _nameController),
                  const SizedBox(height: 25),
                  _buildInputField('Phone', '078 6754323', _phoneController),
                  const SizedBox(height: 25),
                  _buildInputField('License Number', '777743', _licenseController),
                  const SizedBox(height: 25),
                  _buildInputField('Assigned Vehicle', 'Shuttle 12 · ABC-104', _vehicleController),

                  const SizedBox(height: 60),

                  // Dynamic Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _isFormValid ? () {
                        // Submission logic
                      } : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        disabledBackgroundColor: AppColors.primaryLight,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Add Driver',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper for input fields
  Widget _buildInputField(String label, String hint, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.13),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            onChanged: (_) => setState(() {}), 
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.black38),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            ),
          ),
        ),
      ],
    );
  }
}