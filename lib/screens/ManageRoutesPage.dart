import 'package:b2b_app_frontend/screens/CreateRoutePage.dart';
import 'package:flutter/material.dart';
import 'package:b2b_app_frontend/widgets/circle_decoration.dart';

class ManageRoutesPage extends StatelessWidget {
  const ManageRoutesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Branding background circles
          const TopLeftCircles(isLogo: true),
          
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 30),
                _buildSearchBar(),
                const SizedBox(height: 25),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Text(
                    '3 Active Routes',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF2D3142),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _buildRouteCard(
                        context,
                        title: 'Route A - Morning',
                        path: 'Colombo To Avissavella',
                        stops: '5 Stops',
                        time: '07:30',
                        riders: '4 Riders',
                        driver: 'Joseph Mensah',
                      ),
                      _buildRouteCard(
                        context,
                        title: 'Route A - Evening',
                        path: 'Colombo To Avissavella',
                        stops: '5 Stops',
                        time: '05:30',
                        riders: '6 Riders',
                        driver: 'Joseph Mensah',
                      ),
                      _buildRouteCard(
                        context,
                        title: 'Route B - Morning',
                        path: 'Colombo To Horana',
                        stops: '5 Stops',
                        time: '07:30',
                        riders: '4 Riders',
                        driver: 'Joy Vensah',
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
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Manage', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, height: 1.0)),
              Text('Routes', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, height: 1.0)),
            ],
          ),
          const SizedBox(width: 15),
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateRoutePage()));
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
          ),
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
              color: Colors.black.withValues(alpha: 0.05), 
              blurRadius: 10, 
              offset: const Offset(0, 4)
            )
          ],
        ),
        child: const TextField(
          decoration: InputDecoration(
            hintText: 'Search Driver',
            suffixIcon: Icon(Icons.person_search_outlined, color: Colors.black26),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          ),
        ),
      ),
    );
  }

  Widget _buildRouteCard(
    BuildContext context, {
    required String title,
    required String path,
    required String stops,
    required String time,
    required String riders,
    required String driver,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05), 
            blurRadius: 10, 
            offset: const Offset(0, 5)
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF4E4E), 
                  borderRadius: BorderRadius.circular(8)
                ),
                child: Center(
                  child: Text(
                    title.contains('Route ') ? title[6] : 'R', 
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)
                  )
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(color: Color(0xFFFF4E4E), fontWeight: FontWeight.bold, fontSize: 15)),
                    Text(path, style: const TextStyle(color: Color(0xFF2D3142), fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        _infoIcon(Icons.location_on_outlined, stops),
                        const SizedBox(width: 10),
                        _infoIcon(Icons.access_time, time),
                        const SizedBox(width: 10),
                        _infoIcon(Icons.people_outline, riders),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.delete_outline, color: Colors.black26, size: 22),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) => _stopChip('Stop ${index + 1}')),
          ),
          const SizedBox(height: 20),
          
          const SizedBox(height: 15),
          Row(
            children: [
              const Icon(Icons.person_outline, size: 20, color: Colors.black45),
              const SizedBox(width: 8),
              Text(driver, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              const Spacer(),
              ElevatedButton(
                onPressed: () => _showDriverPicker(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF4E4E),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                  minimumSize: const Size(60, 25),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                child: const Text('Change', style: TextStyle(color: Colors.white, fontSize: 10)),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _infoIcon(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.black),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 11, color: Colors.black, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _stopChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(6)),
      child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 9)),
    );
  }

  void _showDriverPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 15),
            Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(height: 25),
            _buildSearchBar(),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildPickerCard('Alex De Silva', 'Shuttle 12 · ABC-104', 'On Duty', const Color(0xFFFF4E4E)),
                  _buildPickerCard('Alex De Silva', 'Van 02 · ABC-102', 'Absent', const Color(0xFFFF8C8C)),
                  _buildPickerCard('Alex De Silva', 'Van 12 · ABC-104', 'Assigned', const Color(0xFF4E8CFF)),
                  _buildPickerCard('Alex De Silva', 'Shuttle 12 · ABC-104', 'On Duty', const Color(0xFFFF4E4E)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPickerCard(String name, String vehicle, String status, Color statusColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05), 
            blurRadius: 10, 
            offset: const Offset(0, 4)
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: statusColor,
            child: const Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16,fontFamily: 'Inter')),
                Text(vehicle, style: const TextStyle(color: Colors.black, fontSize: 13,fontFamily: 'Inter')),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              status,
              style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}