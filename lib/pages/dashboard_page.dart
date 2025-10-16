import 'package:flutter/material.dart';
import 'project_page.dart';
import 'profile_page.dart';

// Halaman utama dengan navigasi bottom bar
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0; // Menyimpan index halaman aktif

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Halaman berubah sesuai index bottom bar
      body: [const DashboardHome(), const ProjectPage(), const ProfilePage()][_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.blue[700],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.work_rounded), label: 'Project'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}

// Tampilan utama dashboard
class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Background gradient biru
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[700]!, Colors.blue[50]!],
            stops: [0.0, 0.3],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20.0),
            children: [
              // Header sambutan dan notifikasi
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Halo, Putra! 👋',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                      Text('Semangat bekerja hari ini', style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                  CircleAvatar(
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.notifications_rounded, color: Colors.white)),
                ],
              ),
              SizedBox(height: 24),

              // Statistik
              Row(
                children: [
                  _buildStat('4', 'Total', Icons.folder_rounded, Colors.orange),
                  SizedBox(width: 12),
                  _buildStat('2', 'Progress', Icons.pending_rounded, Colors.blue),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  _buildStat('2', 'Selesai', Icons.check_circle_rounded, Colors.green),
                  SizedBox(width: 12),
                  _buildStat('8', 'Tim', Icons.group_rounded, Colors.purple),
                ],
              ),
              SizedBox(height: 20),

              // Card produktivitas
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.blue[600]!, Colors.blue[400]!]),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Produktivitas Minggu Ini',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                    SizedBox(height: 8),
                    Text('75% target tercapai', style: TextStyle(color: Colors.white70)),
                    SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: 0.75,
                        backgroundColor: Colors.white24,
                        color: Colors.white,
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Aktivitas terbaru
              Text('Aktivitas Terbaru',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              _buildActivity('Project Mobile App', 'Updated 2 jam lalu', Icons.phone_android_rounded, Colors.blue),
              _buildActivity('Website Redesign', 'Completed today', Icons.web_rounded, Colors.green),
              _buildActivity('API Integration', 'In progress', Icons.api_rounded, Colors.orange),
            ],
          ),
        ),
      ),
    );
  }

  // Card statistik
  Widget _buildStat(String value, String title, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  // Item aktivitas terbaru
  Widget _buildActivity(String title, String subtitle, IconData icon, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
                Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
