import 'package:flutter/material.dart';
import 'login_page.dart';

// Halaman Profil (tidak memiliki state)
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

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
            stops: [0.0, 0.4],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Bagian atas: judul, logout, foto, nama, NPM
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Profil Saya',
                            style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        IconButton(
                          onPressed: () => _showLogout(context),
                          icon: Icon(Icons.logout_rounded, color: Colors.white),
                          style: IconButton.styleFrom(
                              backgroundColor: Colors.white24),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),

                    // Foto profil
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 10)
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage:
                            AssetImage('assets/images/profile.png'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Nama dan NPM
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Text('Achmad Putra Galatama',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                          SizedBox(height: 4),
                          Text('NPM: 2307051009',
                              style:
                                  TextStyle(fontSize: 14, color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Bagian isi profil (scrollable)
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: ListView(
                    padding: EdgeInsets.all(20),
                    children: [
                      // Statistik singkat
                      Row(
                        children: [
                          _stat('4', 'Projects', Icons.work_rounded,
                              Colors.orange),
                          SizedBox(width: 10),
                          _stat('5', 'Skills', Icons.code_rounded,
                              Colors.purple),
                          SizedBox(width: 10),
                          _stat('2', 'Awards', Icons.star_rounded,
                              Colors.amber),
                        ],
                      ),
                      SizedBox(height: 20),

                      // Tentang Saya
                      _title('Tentang Saya'),
                      SizedBox(height: 8),
                      _card(
                          child: Text(
                        'Mahasiswa Informatika yang passionate dalam pengembangan aplikasi mobile dengan Flutter dan teknologi cross-platform.',
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                            height: 1.5),
                      )),
                      SizedBox(height: 20),

                      // Skills
                      _title('Skills'),
                      SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ['Flutter', 'Dart', 'Firebase', 'UI/UX', 'Git']
                            .map((s) => Chip(
                                  label: Text(s),
                                  backgroundColor: Colors.blue[100],
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                ))
                            .toList(),
                      ),
                      SizedBox(height: 20),

                      // Kontak
                      _title('Kontak'),
                      SizedBox(height: 8),
                      _contact(Icons.email_rounded,
                          'achmadputra004@gmail.com', Colors.red),
                      _contact(Icons.location_on_rounded,
                          'Bandar Lampung, Indonesia', Colors.green),
                      SizedBox(height: 16),

                      // Tombol logout besar
                      ElevatedButton.icon(
                        onPressed: () => _showLogout(context),
                        icon: Icon(Icons.logout_rounded),
                        label: Text('LOGOUT',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red[400],
                          foregroundColor: Colors.white,
                          minimumSize: Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Kartu statistik (Projects, Skills, Awards)
  Widget _stat(String val, String label, IconData icon, Color color) =>
      Expanded(
        child: _card(
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              SizedBox(height: 8),
              Text(val,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text(label,
                  style: TextStyle(fontSize: 11, color: Colors.grey[600])),
            ],
          ),
        ),
      );

  // Template card putih
  Widget _card({required Widget child}) => Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: child,
      );

  // Judul section
  Widget _title(String t) => Text(
        t,
        style: TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey[800]),
      );

  // Item kontak (email & lokasi)
  Widget _contact(IconData icon, String text, Color color) => Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              radius: 18,
              child: Icon(icon, color: color, size: 18),
            ),
            SizedBox(width: 12),
            Expanded(child: Text(text, style: TextStyle(fontSize: 13))),
          ],
        ),
      );

  // Dialog konfirmasi logout
  void _showLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Konfirmasi Logout'),
        content: Text('Yakin ingin keluar?'),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
            ),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red[400]),
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}
