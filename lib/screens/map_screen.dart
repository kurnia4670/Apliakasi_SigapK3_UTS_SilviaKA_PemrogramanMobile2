import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import '../data/dummy_locations.dart';
import '../model/location_model.dart';
class MapScreen extends StatefulWidget {
  final MapController controller;
  final LocationModel? selected;
  final ValueChanged<LocationModel> onSelect;
  final VoidCallback onClear;
  const MapScreen({
    super.key,
    required this.controller,
    required this.selected,
    required this.onSelect,
    required this.onClear,
  });
  @override
  State<MapScreen> createState() => _MapScreenState();
}
class _MapScreenState extends State<MapScreen> {
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();
  String _query = '';
  @override
  void initState() {
    super.initState();
    // Rebuild saat kolom cari mendapat/kehilangan fokus.
    _searchFocus.addListener(() => setState(() {}));
  }
  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }
  // Hasil pencarian berdasarkan nama unit atau bagian/area.
  List<LocationModel> get _hasil {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return dummyLocations;
    return dummyLocations
        .where((l) =>
            l.nama.toLowerCase().contains(q) ||
            l.area.toLowerCase().contains(q))
 .toList();
  }
  void _pilih(LocationModel loc) {
    _searchFocus.unfocus();
    _searchController.clear();
    setState(() => _query = '');
    widget.onSelect(loc);
  }
  Widget _marker(LocationModel loc) {
    final dipilih = widget.selected == loc;
    return GestureDetector(
      onTap: () => _pilih(loc),
      child: Container(
        decoration: BoxDecoration(
          color: loc.kategori.color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: dipilih ? 4 : 2),
          boxShadow: const [BoxShadow(blurRadius: 4, color: Colors.black38)],
        ),
        child: Icon(
          loc.kategori.icon,
          color: Colors.white,
          size: dipilih ? 26 : 18,
        ),
      ),
    );
  }
  Widget _legenda() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final r in RiskLevel.values)
              Row(children: [
                Icon(r.icon, color: r.color, size: 18),
                const SizedBox(width: 4),
                Text(r.label, style: const TextStyle(fontSize: 12)),
              ]),
          ],
        ),
      ),
    );
  }
  Widget _daftarHasil() {
    final hasil = _hasil;
    return Card(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 280),
        child: hasil.isEmpty
            ? const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Unit tidak ditemukan'),
              )
            : ListView.builder(
                shrinkWrap: true,
                itemCount: hasil.length,
                itemBuilder: (context, i) {
                  final l = hasil[i];
                  return ListTile(
                    leading: Icon(l.kategori.icon, color: l.kategori.color),
                    title: Text(l.nama),
                    subtitle: Text('${l.area} • ${l.kategori.label}'),
                    onTap: () => _pilih(l),
                  );
                },
              ),
      ),
    );
  }
   @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FlutterMap(
          mapController: widget.controller,
          options: MapOptions(
            initialCenter: kMapCenter,
            initialZoom: 16,
            onTap: (_, __) => _searchFocus.unfocus(),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.sigap_k3',
            ),
            MarkerLayer(
              markers: [
                for (final l in dummyLocations)
                  Marker(
                    point: l.point,
                    width: 48,
                    height: 48,
                    child: _marker(l),
                  ),
              ],
            ),
          ],
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(28),
                  child: TextField(
                    controller: _searchController,
                    focusNode: _searchFocus,
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: 'Cari unit atau bagian...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                _searchFocus.hasFocus ? _daftarHasil() : _legenda(),
              ],
            ),
          ),
        ),
        if (widget.selected != null)
          Align(
            alignment: Alignment.bottomCenter,
            child: _KartuDetail(
              lokasi: widget.selected!,
              onTutup: widget.onClear,
            ),
          ),
      ],
    );
  }
}
/// Kartu detail yang muncul di bawah peta saat sebuah unit dipilih.
class _KartuDetail extends StatelessWidget {
  final LocationModel lokasi;
  final VoidCallback onTutup;
  const _KartuDetail({required this.lokasi, required this.onTutup});
    Widget _info(String judul, String isi) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            judul,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
          Text(isi),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final k = lokasi.kategori;
    return Card(
      margin: const EdgeInsets.all(12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 300),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: k.color,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(k.icon, color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          k.label,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: onTutup,
                  ),
                ],
              ),
              Text(
                lokasi.nama,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(lokasi.area, style: const TextStyle(color: Colors.grey)),
              _info('Keterangan', lokasi.keterangan),
              _info('APD yang diperlukan', lokasi.apd),
              _info('Catatan akses', lokasi.catatanAkses),
               ],
          ),
        ),
      ),
    );
  }
}