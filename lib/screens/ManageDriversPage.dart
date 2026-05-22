import 'package:b2b_app_frontend/screens/AddDriversPage.dart';
import 'package:flutter/material.dart';
import 'package:b2b_app_frontend/widgets/circle_decoration.dart';

class ManageDriversPage extends StatelessWidget {
  const ManageDriversPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. TOP BRANDING CIRCLES
          const TopLeftCircles(isLogo: true),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 2. HEADER: Title and Add Button
                _buildHeader(context),

                const SizedBox(height: 30),

                // 3. SEARCH BAR
                _buildSearchBar(),

                const SizedBox(height: 20),

                // 4. STATUS SUMMARY
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Text(
                    '10 Drivers · 2 On Duty',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // 5. DRIVER LIST
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _buildDriverCard(
                        name: 'Joseph Mensah',
                        license: '88421',
                        phone: '078 3654333',
                        shuttle: 'Shuttle 1 · ABC-214',
                        isOnDuty: true,
                      ),
                      _buildDriverCard(
                        name: 'Joy Vensah',
                        license: '18431',
                        phone: '078 3624433',
                        shuttle: 'Shuttle 3 · ABC-204',
                        isOnDuty: true,
                      ),
                      _buildDriverCard(
                        name: 'Lio Joshep',
                        license: '38221',
                        phone: '078 9876333',
                        shuttle: 'Shuttle 12 · ABC-104',
                        isOnDuty: false,
                      ),
                      _buildDriverCard(
                        name: 'Joseph Mensah',
                        license: '38431',
                        phone: '078 3645833',
                        shuttle: 'Van 11 · ABC-200',
                        isOnDuty: false,
                      ),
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Manage',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, height: 1.0,fontFamily: 'DM Sans'),
              ),
              Text(
                'Drivers',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, height: 1.0,fontFamily: 'DM Sans'),
              ),
            ],
          ),
          const SizedBox(width: 15),
           GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddDriversPage()),
              );
            },
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFFFF4E4E),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 35),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const TextField(
          decoration: InputDecoration(
            hintText: 'Search Driver',
            prefixIcon: SizedBox.shrink(), // Keeps text on the left
            suffixIcon: Icon(Icons.person_search_outlined, color: Colors.black26),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          ),
        ),
      ),
    );
  }

  Widget _buildDriverCard({
    required String name,
    required String license,
    required String phone,
    required String shuttle,
    required bool isOnDuty,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFFFF4E4E),
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('license number-$license', style: const TextStyle(color: Colors.black, fontSize: 13)),
                    Row(
                      children: [
                        const Icon(Icons.phone_outlined, size: 14, color: Colors.black54),
                        const SizedBox(width: 5),
                        Text(phone, style: const TextStyle(color: Colors.black, fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isOnDuty ? const Color(0xFFFF4E4E) : const Color(0xFFFF4E4E).withOpacity(0.4),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  isOnDuty ? 'On Duty' : 'Off Duty',
                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Icon(Icons.directions_bus_filled_outlined, size: 20, color: Colors.black87),
              const SizedBox(width: 8),
              Text(shuttle, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
              const SizedBox(width: 10),
              const Icon(Icons.delete_outline, color: Colors.black26),
            ],
          ),
        ],
      ),
    );
  }
}