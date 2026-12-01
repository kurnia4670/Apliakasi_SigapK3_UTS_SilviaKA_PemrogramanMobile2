import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
/// Tiga kategori area pada peta K3.
enum RiskLevel { berbahaya, izin, umum }
extension RiskLevelX on RiskLevel {
  String get label => switch (this) {
        RiskLevel.berbahaya => 'Berbahaya',
        RiskLevel.izin => 'Perlu Izin/APD',
        RiskLevel.umum => 'Umum',
      };
  Color get color => switch (this) {
        RiskLevel.berbahaya => Colors.red,
        RiskLevel.izin => Colors.amber.shade800,
        RiskLevel.umum => Colors.green,
      };
  IconData get icon => switch (this) {
        RiskLevel.berbahaya => Icons.dangerous,
        RiskLevel.izin => Icons.warning_amber_rounded,
        RiskLevel.umum => Icons.check_circle,
      };
}
class LocationModel {
  final String nama;
  final String area;
  final double latitude;
  final double longitude;
  final RiskLevel kategori;
  final String keterangan;
  final String apd;
  final String catatanAkses;
  const LocationModel({
    required this.nama,
    required this.area,
    required this.latitude,
    required this.longitude,
    required this.kategori,
    required this.keterangan,
    required this.apd,
    required this.catatanAkses,
  });
  LatLng get point => LatLng(latitude, longitude);
}