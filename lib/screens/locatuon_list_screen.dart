import 'package:flutter/material.dart';
import '../data/dummy_locations.dart';
import '../model/location_model.dart';
class LocationListScreen extends StatefulWidget {
  final ValueChanged<LocationModel> onSelect;
  const LocationListScreen({super.key, required this.onSelect});
  @override
  State<LocationListScreen> createState() => _LocationListScreenState();
}
class _LocationListScreenState extends State<LocationListScreen> {
  RiskLevel? _filter; // null = tampilkan semua
  @override
  Widget build(BuildContext context) {
    final items = _filter == null
        ? dummyLocations
        : dummyLocations.where((l) => l.kategori == _filter).toList();
    return Column(
      children: [
        SizedBox(
          height: 56,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: const Text('Semua'),
                  selected: _filter == null,
                  onSelected: (_) => setState(() => _filter = null),
                ),
              ),
              for (final r in RiskLevel.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    avatar: Icon(r.icon, color: r.color, size: 18),
                    label: Text(r.label),
                    selected: _filter == r,
                    onSelected: (_) => setState(() => _filter = r),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final l = items[i];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: l.kategori.color,
                    child: Icon(l.kategori.icon, color: Colors.white),
                  ),
                  title: Text(l.nama),
                  subtitle: Text('${l.area} • ${l.kategori.label}'),
                  trailing: const Icon(Icons.map_outlined),
                  onTap: () => widget.onSelect(l),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}