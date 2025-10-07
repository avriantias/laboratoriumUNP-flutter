import 'package:flutter/material.dart';
import 'package:laboratorium/shared/theme.dart';
import 'package:laboratorium/views/pages/home_page.dart';
import 'package:laboratorium/views/pages/pembayaran_page.dart';
import 'package:laboratorium/views/pages/pengajuan_page.dart';
import 'package:laboratorium/views/pages/profil_page.dart';

class BottomnavigationPage extends StatefulWidget {
  final int initialIndex;
  const BottomnavigationPage({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<BottomnavigationPage> createState() => _BottomnavigationPageState();
}

class _BottomnavigationPageState extends State<BottomnavigationPage> {
  late int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  final screen = [
    const HomePage(),
    const PengajuanPage(),
    const PembayaranPage(),
    const ProfilPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Tambahkan method ini
  void updateIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: screen.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        backgroundColor: lightBackgroundColor,
        selectedItemColor: blueColor,
        unselectedItemColor: greyColor,
        selectedLabelStyle: greyTextStyle.copyWith(
          fontSize: 12,
          fontWeight: regular,
        ),
        unselectedLabelStyle: greyTextStyle.copyWith(
          fontSize: 12,
          fontWeight: regular,
        ),
        landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_rounded,
              color: _selectedIndex == 0 ? blueColor : greyColor,
              size: 30,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.edit_document,
              color: _selectedIndex == 1 ? blueColor : greyColor,
              size: 30,
            ),
            label: 'Pengajuan',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.wallet,
              color: _selectedIndex == 2 ? blueColor : greyColor,
              size: 30,
            ),
            label: 'Pembayaran',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
              color: _selectedIndex == 3 ? blueColor : greyColor,
              size: 30,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
