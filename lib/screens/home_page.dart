import 'package:b2b_app_frontend/screens/ManageDriversPage.dart';
import 'package:b2b_app_frontend/screens/ManageEmployeesPage.dart';
import 'package:b2b_app_frontend/screens/ManageRoutesPage.dart';
import 'package:b2b_app_frontend/theme/app_colors.dart';
import 'package:b2b_app_frontend/widgets/circle_decoration.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
           const TopLeftCircles(isLogo: true),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.grey[300]!),
                            ),
                            child: const Text(
                              'English',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Hi, admin',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'ACME001 · ACME-001',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 50),

                  // Red Status Card
                  Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFFF4E4E), // Start color: #FF4E4E
                        Color(0xFFFB8583), // End color: #FB8583
      ],
    ),
    borderRadius: BorderRadius.circular(20),
  ),
  child: const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Today',
        style: TextStyle(
          color: Colors.white,
          fontSize: 14,
        ),
      ),
      SizedBox(height: 6),
      Text(
        '06 Drivers on Duty',
        style: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 16),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'All systems normal',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
          Icon(
            Icons.show_chart_rounded,
            color: Colors.white,
            size: 20,
          ),
        ],
      ),
    ],
  ),
),

                  const SizedBox(height: 24),

                  // Stats Grid
                  Row(
                    children: [
                      Expanded(child: _buildStatCard('EMPLOYEES', '50', Icons.people_alt_rounded)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildStatCard('DRIVERS', '10', Icons.badge_rounded)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildStatCard('ACTIVE ROUTES', '05', Icons.route_rounded)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildStatCard('VEHICLES', '10', Icons.directions_bus_rounded)),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Quick Actions
                  const Text(
                    'QUICK ACTIONS',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildActionTile('MANAGE EMPLOYEE', Icons.people_outline, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ManageEmployeesPage()),
                    );
                    
                  }),
                  const SizedBox(height: 12),
                  _buildActionTile('MANAGE DRIVERS', Icons.badge_outlined, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ManageDriversPage()),
                    );
                  }),
                  const SizedBox(height: 12),
                  _buildActionTile('MANAGE ROUTES', Icons.route_outlined, () {
                   Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ManageRoutesPage()),
                    );
                  }),
                 
                  
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.20),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Row for Title and Icon Box
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 8),
            // Icon inside a box
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: const Color(0xFFFF4E4E),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(
                icon,
                size: 14,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Value below
        Text(
          value,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Inter', 
          ),
        ),
      ],
    ),
  );
}

  Widget _buildActionTile(String title, IconData icon, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFFF4E4E),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              fontFamily: 'Inter',
            ),
          ),
          const Spacer(),
          Icon(Icons.chevron_right, color: Colors.grey[400], size: 20),
        ],
      ),
    ),
  );
}
  
  Widget _buildBottomNav() {
    return Container(
      height: 65,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFF4E4E),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Row(
              children: [
                Icon(Icons.home_filled, color: Colors.white, size: 18),
                SizedBox(width: 6),
                Text(
                  'Home',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.description_outlined, color: Colors.grey[400], size: 22),
          Icon(Icons.notifications_none, color: Colors.grey[400], size: 22),
          Icon(Icons.person_outline, color: Colors.grey[400], size: 22),
        ],
      ),
    );
  }
}