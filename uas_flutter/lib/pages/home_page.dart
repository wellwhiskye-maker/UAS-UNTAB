import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';
import 'dashboard_page.dart';
import 'login_page.dart';
import 'mahasiswa_page.dart';
import 'dosen_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  late final List<Widget> halaman;

  @override
  void initState() {
    super.initState();

    halaman = [
      DashboardPage(
        onMenuTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
      const MahasiswaPage(),
      const DosenPage(),
    ];
  }

  Future<void> logout() async {
    await ApiService.logout();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Text("Sistem Akademik"),
        centerTitle: true,
      ),

      body: halaman[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        onTap: (index) async {
          if (index == 3) {
            await logout();
            return;
          }

          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Mahasiswa"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Dosen"),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: "Logout"),
        ],
      ),
    );
  }
}
