import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/user_model.dart';
/// Akun disimpan di HP (shared_preferences). Password disimpan sebagai hash
/// SHA-256, bukan teks asli. Memakai async/await dan try/catch (Pertemuan 2).
class AuthService {
  static const _usersKey = 'users';
  static const _sessionKey = 'session_username';
 static String _hash(String password) =>
      sha256.convert(utf8.encode(password)).toString();
  // READ: ambil semua akun yang tersimpan.
  static Future<List<UserModel>> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return []; // data rusak: anggap belum ada akun
    }
  }
  /// CREATE: mengembalikan pesan error, atau null jika berhasil.
  static Future<String?> register({
    required String instansi,
    required String jabatan,
    required String nama,
    required String username,
    required String password,
  }) async {
    final users = await _loadUsers();
    final uname = username.trim().toLowerCase();
    if (users.any((u) => u.username == uname)) {
      return 'Username sudah dipakai, pilih username lain';
    }
    users.add(UserModel(
      instansi: instansi.trim(),
      jabatan: jabatan.trim(),
      nama: nama.trim(),
      username: uname,
      passwordHash: _hash(password),
    ));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _usersKey,
      jsonEncode(users.map((u) => u.toJson()).toList()),
    );
    return null;
  }
  /// Mengembalikan user jika cocok, atau null jika gagal.
  static Future<UserModel?> login(String username, String password) async {
    final uname = username.trim().toLowerCase();
    for (final u in await _loadUsers()) {
      if (u.username == uname && u.passwordHash == _hash(password)) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_sessionKey, u.username);
        return u;
      }
    }
    return null;
  }
  /// Dipakai Splash: apakah sebelumnya sudah login?
  static Future<UserModel?> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final uname = prefs.getString(_sessionKey);
    if (uname == null) return null;
    for (final u in await _loadUsers()) {
      if (u.username == uname) return u;
    }
    return null;
  }
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
}