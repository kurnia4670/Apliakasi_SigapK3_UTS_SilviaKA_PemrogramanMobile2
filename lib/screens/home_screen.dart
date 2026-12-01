import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import '../app_theme.dart';
import '../model/location_model.dart';
import '../model/user_model.dart';
import '../services/auth_service.dart';
import 'about_screen.dart';
import 'locatuon_list_screen.dart';
import 'login_screen.dart';
import 'map_screen.dart';
class HomeScreen extends StatefulWidget {
  final UserModel user;
  const HomeScreen({super.key, required this.user});
 @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int _index = 0; // tab aktif
  LocationModel? _selected; // unit yang dipilih (dipakai Peta dan Daftar)
  final _mapController = MapController();
  static const _judul = ['Peta K3', 'Daftar Unit', 'Tentang Aplikasi'];
  // Dipanggil dari Peta maupun Daftar Unit: pilih unit, buka tab Peta.
  void _pilih(LocationModel loc) {
    setState(() {
      _selected = loc;
      _index = 0;
    });
    _mapController.move(loc.point, 17);
  }
  Future<void> _logout() async {
    await AuthService.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_judul[_index]),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      
      body: IndexedStack(
        index: _index,
        children: [
          MapScreen(
            controller: _mapController,
            selected: _selected,
            onSelect: _pilih,
            onClear: () => setState(() => _selected = null),
          ),
          LocationListScreen(onSelect: _pilih),
          AboutScreen(user: widget.user),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: AppTheme.primary,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: 'Peta',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'Daftar Unit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'About',
          ),
        ],
      ),
    );
  }
}