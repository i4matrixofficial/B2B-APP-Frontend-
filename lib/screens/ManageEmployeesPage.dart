import 'package:b2b_app_frontend/screens/AddEmployeePage.dart';
import 'package:b2b_app_frontend/theme/app_colors.dart';
import 'package:b2b_app_frontend/widgets/circle_decoration.dart';
import 'package:flutter/material.dart';

class ManageEmployeesPage extends StatelessWidget {
  const ManageEmployeesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Precise Corner Decoration
          const TopLeftCircles(isLogo: true),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // TOPIC: Manage Employees
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Manage',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              height: 1.0,
                              fontFamily: 'DM Sans',
                            ),
                          ),
                          Text(
                            'Employees',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              height: 1.0,
                              fontFamily: 'DM Sans',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      // PLUS ICON
                      GestureDetector(
                        onTap: () {
                          // Add your action here
                           Navigator.push(context, MaterialPageRoute(builder: (context) => AddEmployeePage()));
                        },
                        child: Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF4E4E),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFF4E4E).withValues(alpha: 0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // Search Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Search Employee',
                        hintStyle: TextStyle(color: Colors.black26),
                        border: InputBorder.none,
                        suffixIcon: Icon(Icons.person_search_outlined, color: Colors.black26),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // Employee List
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _buildEmployeeCard('Kumari Perera', '45258', 'Finance', 'Route C-Pitipana'),
                      _buildEmployeeCard('Kumari Ekanayeka', '45345', 'Finance', 'Route A-Colombo'),
                      _buildEmployeeCard('Chamath Fernando', '87258', 'Finance', 'Route C-Pitipana'),
                      _buildEmployeeCard('Sugath Perera', '22256', 'Marketing', 'Route D-Awissavella'),
                      _buildEmployeeCard('Kumari Perera', '12256', 'Finance', 'Route C-Pitipana'),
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

  Widget _buildEmployeeCard(String name, String id, String dept, String route) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Red Circular Profile Icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Color(0xFFFF4E4E),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 15),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  'Employee ID -$id',
                  style: const TextStyle(color: Colors.black, fontSize: 12, fontFamily: 'Inter'),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      dept,
                      style: const TextStyle(color: Colors.black87, fontSize: 12, fontFamily: 'Inter'),
                    ),
                    const Text('  •  ', style: TextStyle(color: Colors.black)),
                    Text(
                      route,
                      style: const TextStyle(color: Colors.black87, fontSize: 12, fontFamily: 'Inter'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Delete Icon
          const Icon(Icons.delete_outline, color: Colors.black),
        ],
      ),
    );
  }
}