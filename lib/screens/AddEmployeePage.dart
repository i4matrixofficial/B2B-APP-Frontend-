import 'package:b2b_app_frontend/theme/app_colors.dart';
import 'package:b2b_app_frontend/widgets/circle_decoration.dart';
import 'package:flutter/material.dart';

class AddEmployeePage extends StatefulWidget {
  const AddEmployeePage({super.key});

  @override
  State<AddEmployeePage> createState() => _AddEmployeePageState();
}

class _AddEmployeePageState extends State<AddEmployeePage> {
  // Controllers to track text input
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();

  // Variables to store selected dropdown values
  String? _selectedDepartment;
  String? _selectedRoute;

  // Boolean to check if the form is fully filled
  bool get _isFormValid {
    return _nameController.text.isNotEmpty &&
        _idController.text.isNotEmpty &&
        _selectedDepartment != null &&
        _selectedRoute != null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const TopLeftCircles(isLogo: true),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  
                  // Header Section
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 0, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(Icons.arrow_circle_left_outlined, size: 32, color: Colors.black),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Add Employee',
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

                  // Form Fields
                  _buildInputField('Name', 'Alex De Silva', _nameController),
                  const SizedBox(height: 25),
                  _buildInputField('Employee ID', '45256', _idController),
                  const SizedBox(height: 25),
                  _buildDropdownField(
                    'Department',
                    'Select Department',
                    ['Finance', 'Marketing', 'Operations', 'HR', 'IT'],
                    _selectedDepartment,
                    (val) => setState(() => _selectedDepartment = val),
                  ),
                  const SizedBox(height: 25),
                  _buildDropdownField(
                    'Assigned Route',
                    'Assign Route',
                    ['Route A-Colombo', 'Route B-Kandy', 'Route C-Pitipana', 'Route D-Awissavella'],
                    _selectedRoute,
                    (val) => setState(() => _selectedRoute = val),
                  ),

                  const SizedBox(height: 60),

                  // Dynamic Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _isFormValid ? () { /* Submit Logic */ } : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        disabledBackgroundColor: AppColors.primaryLight,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Add Employee',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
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

  Widget _buildInputField(String label, String hint, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
        const SizedBox(height: 8),
        Container(
          decoration: _fieldDecoration(),
          child: TextField(
            controller: controller,
            onChanged: (_) => setState(() {}), // Refresh to check form validity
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

  Widget _buildDropdownField(String label, String hint, List<String> options, String? currentVal, Function(String?) onChange) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: _fieldDecoration(),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              hint: Text(hint, style: const TextStyle(color: Colors.black38)),
              value: currentVal, // This ensures the selected value stays visible
              items: options.map((String value) {
                return DropdownMenuItem<String>(value: value, child: Text(value));
              }).toList(),
              onChanged: onChange,
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }

  BoxDecoration _fieldDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.13),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}