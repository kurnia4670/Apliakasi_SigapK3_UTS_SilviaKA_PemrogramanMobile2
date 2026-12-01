import 'package:flutter/material.dart';
import '../services/auth_service.dart';
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _instansi = TextEditingController();
  final _jabatan = TextEditingController();
  final _nama = TextEditingController();
  final _username = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  @override
  void dispose() {
    _instansi.dispose();
    _jabatan.dispose();
    _nama.dispose();
    _username.dispose();
    _password.dispose();
    super.dispose();
  }
  Future<void> _daftar() async {
    if (!_formKey.currentState!.validate()) return;
    final error = await AuthService.register(
      instansi: _instansi.text,
      jabatan: _jabatan.text,
      nama: _nama.text,
      username: _username.text,
      password: _password.text,
    );
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    if (error != null) {
      messenger.showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    messenger.showSnackBar(
      const SnackBar(content: Text('Registrasi berhasil, silakan masuk')),
    );
    Navigator.pop(context);
  }
  // Satu widget untuk semua kolom biasa, supaya tampilan konsisten.
  Widget _field(TextEditingController c, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: c,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        validator: (v) =>
            (v == null || v.trim().isEmpty) ? '$label wajib diisi' : null,
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
             key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _field(_instansi, 'Instansi', Icons.business),
              _field(_jabatan, 'Jabatan', Icons.badge),
              _field(_nama, 'Nama', Icons.person),
              _field(_username, 'Username', Icons.alternate_email),
              TextFormField(
                controller: _password,
                obscureText: _obscure,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscure ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Password wajib diisi';
                  if (v.length < 6) return 'Password minimal 6 karakter';
                  return null;
                },
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: _daftar, child: const Text('Daftar')),
            ],
          ),
        ),
      ),
    );
  }
}