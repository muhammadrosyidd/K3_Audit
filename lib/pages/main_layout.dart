import 'package:flutter/material.dart';
import '../widgets/sidebar.dart';
import '../widgets/topbar.dart';
import 'dashboard_page.dart';
import 'data_audit_page.dart';
import 'hazard_page.dart';
import 'laporan_page.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;
  bool isSidebarVisible = true; // 👈 status sidebar

  final List<Widget> pages = const [
    DashboardPage(),
    DataAuditPage(),
    HazardPage(),
    LaporanPage(),
  ];

  void onSelectMenu(int index) => setState(() => selectedIndex = index);

  void toggleSidebar() => setState(() => isSidebarVisible = !isSidebarVisible);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar hanya muncul jika true
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: isSidebarVisible ? 220 : 0,
            child: isSidebarVisible
                ? Sidebar(selectedIndex: selectedIndex, onSelect: onSelectMenu)
                : null,
          ),

          // Konten utama
          Expanded(
            child: Column(
              children: [
                TopBar(onToggleSidebar: toggleSidebar), // 👈 kirim callback
                Expanded(
                  child: Container(
                    color: Colors.grey.shade50,
                    child: pages[selectedIndex],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
