import 'package:flutter/material.dart';

class ProjectPage extends StatefulWidget {
  const ProjectPage({super.key});
  @override
  State<ProjectPage> createState() => _ProjectPageState();
}

class _ProjectPageState extends State<ProjectPage> {
  String _filter = 'Semua'; // Filter aktif

  // Data project
  final List<Map<String, String>> projects = [
    {'judul': 'Website Portofolio', 'status': 'Selesai', 'kategori': 'Web'},
    {'judul': 'Aplikasi Flutter Profil', 'status': 'Progress', 'kategori': 'Mobile'},
    {'judul': 'Dashboard Excel ATK', 'status': 'Selesai', 'kategori': 'Desktop'},
    {'judul': 'Sistem Informasi Futsal', 'status': 'Planning', 'kategori': 'Web'},
  ];

  // Filter list project
  List<Map<String, String>> get filtered =>
      _filter == 'Semua' ? projects : projects.where((p) => p['status'] == _filter).toList();

  // Warna sesuai status
  Color _statusColor(String s) =>
      s == 'Selesai' ? Colors.green : s == 'Progress' ? Colors.orange : Colors.blue;

  // Icon sesuai kategori
  IconData _icon(String k) =>
      k == 'Mobile' ? Icons.phone_android_rounded : k == 'Web' ? Icons.web_rounded : Icons.desktop_windows_rounded;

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
            stops: [0.0, 0.25],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header: judul, counter, filter
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Project Saya',
                            style: TextStyle(
                                fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              color: Colors.white24, borderRadius: BorderRadius.circular(12)),
                          child: Text('${filtered.length}',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    // Filter chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            ['Semua', 'Selesai', 'Progress', 'Planning'].map((e) => _chip(e)).toList(),
                      ),
                    ),
                  ],
                ),
              ),

              // List project
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemCount: filtered.length,
                  itemBuilder: (context, i) {
                    final p = filtered[i];
                    return Container(
                      margin: EdgeInsets.only(bottom: 16),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
                      ),
                      child: Row(
                        children: [
                          // Icon project
                          Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: _statusColor(p['status']!).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(_icon(p['kategori']!),
                                color: _statusColor(p['status']!), size: 28),
                          ),
                          SizedBox(width: 16),
                          // Info project
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p['judul']!,
                                    style: TextStyle(
                                        fontSize: 16, fontWeight: FontWeight.bold)),
                                SizedBox(height: 4),
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: _statusColor(p['status']!).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(p['status']!,
                                          style: TextStyle(
                                              fontSize: 11,
                                              color: _statusColor(p['status']!),
                                              fontWeight: FontWeight.w600)),
                                    ),
                                    SizedBox(width: 8),
                                    Text('• ${p['kategori']}',
                                        style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios_rounded,
                              size: 16, color: Colors.grey[400]),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget chip filter
  Widget _chip(String label) {
    final selected = _filter == label;
    return GestureDetector(
      onTap: () => setState(() => _filter = label),
      child: Container(
        margin: EdgeInsets.only(right: 8),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.white24,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.blue[700] : Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
