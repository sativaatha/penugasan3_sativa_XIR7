import 'package:flutter/material.dart';
import 'package:flutter_application_5/models/user_login.dart';

class BottomNav extends StatefulWidget {
  final int activePage;
  const BottomNav(this.activePage, {super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  final UserLogin userLogin = UserLogin();
  String? role;

  Future<void> getDataLogin() async {
    final user = await userLogin.getUserLogin();
    if (user.status != false) {
      setState(() => role = user.role);
    } else {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/login',
        (route) => false,
      );
    }
  }

  @override
  void initState() {
    super.initState();
    getDataLogin();
  }

  void getLink(int index) {
    if (role == "admin") {
      Navigator.pushReplacementNamed(
        context,
        index == 0 ? '/dashboard' : '/movie',
      );
    } else if (role == "kasir") {
      Navigator.pushReplacementNamed(
        context,
        index == 0 ? '/dashboard' : '/pesan',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (role == null) return const SizedBox.shrink();

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.only(top: 6),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFE4F0), // sama dengan dashboard
              Color(0xFFE9E2FF),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.purple.withOpacity(0.18),
              blurRadius: 18,
              offset: const Offset(0, -6),
            ),
          ],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white.withOpacity(0.92),
            elevation: 0,
            currentIndex: widget.activePage,
            onTap: getLink,
            selectedItemColor: const Color(0xFF7B2CBF),
            unselectedItemColor: Colors.grey.shade500,
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            unselectedLabelStyle: const TextStyle(fontSize: 11),
            items: role == "admin"
                ? const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home_rounded),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.inventory_2_rounded),
                      label: 'Data Produk',
                    ),
                  ]
                : const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home_rounded),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.receipt_long_rounded),
                      label: 'Transaksi',
                    ),
                  ],
          ),
        ),
      ),
    );
  }
}
