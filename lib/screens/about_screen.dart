import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../model/user_model.dart';

const String kCopyright = 'Copyright by SilviaKA 24552011151';
class AboutScreen extends StatelessWidget {
  final UserModel user;
  const AboutScreen({super.key, required this.user});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Icon(Icons.shield_outlined, size: 72, color: AppTheme.primary),
        const Text(
          'SIGAP K3',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const Text(
          'Versi 1.0.0',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 16),
        const Text(
          'SIGAP K3 (Sistem Informasi Geospasial Area Proyek K3) membantu '
          'petugas K3 mengenali lokasi berbahaya, lokasi yang perlu '
          'izin/APD, dan lokasi umum, lengkap dengan catatan akses.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.person),
                title: Text(user.nama),
                subtitle: const Text('Nama'),
              ),
 ListTile(
                leading: const Icon(Icons.badge),
                title: Text(user.jabatan),
                subtitle: const Text('Jabatan'),
              ),
              ListTile(
                leading: const Icon(Icons.business),
                title: Text(user.instansi),
                subtitle: const Text('Instansi'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          kCopyright,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}