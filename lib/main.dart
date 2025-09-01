import 'package:flutter/material.dart';

void main() {
  runApp(const JurnalGuruApp());
}

class JurnalGuruApp extends StatelessWidget {
  const JurnalGuruApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jurnal Guru',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String _role = "Guru"; // Default role

  void _login() {
    if (_role == "Guru") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const GuruDashboard()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AdminDashboard()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Masuk")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Pilih Peran Anda",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: _role,
              items: const [
                DropdownMenuItem(value: "Guru", child: Text("Guru")),
                DropdownMenuItem(value: "Admin", child: Text("Admin")),
              ],
              onChanged: (value) {
                setState(() {
                  _role = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _login,
              child: const Text("Masuk"),
            ),
          ],
        ),
      ),
    );
  }
}

class GuruDashboard extends StatelessWidget {
  const GuruDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Guru")),
      body: ListView(
        children: const [
          ListTile(title: Text("📋 Daftar Kehadiran")),
          ListTile(title: Text("✏️ Input Materi Mengajar")),
          ListTile(title: Text("📊 Laporan Harian")),
        ],
      ),
    );
  }
}

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Admin")),
      body: ListView(
        children: const [
          ListTile(title: Text("👩‍🏫 Data Guru")),
          ListTile(title: Text("🧑‍🎓 Data Siswa")),
          ListTile(title: Text("📅 Laporan Bulanan")),
        ],
      ),
    );
  }
}
