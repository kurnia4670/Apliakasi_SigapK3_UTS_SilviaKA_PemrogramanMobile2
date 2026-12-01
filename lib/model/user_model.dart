
class UserModel {
  final String instansi;
  final String jabatan;
  final String nama;
  final String username;
  final String passwordHash;
  const UserModel({
    required this.instansi,
    required this.jabatan,
    required this.nama,
    required this.username,
    required this.passwordHash,
  });
  Map<String, dynamic> toJson() => {
        'instansi': instansi,
        'jabatan': jabatan,
        'nama': nama,
        'username': username,
        'passwordHash': passwordHash,
      };
  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
        instansi: j['instansi'] as String,
        jabatan: j['jabatan'] as String,
        nama: j['nama'] as String,
        username: j['username'] as String,
        passwordHash: j['passwordHash'] as String,
      );
}