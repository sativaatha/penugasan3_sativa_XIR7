import 'package:flutter/material.dart';
import 'package:flutter_application_5/widgets/bottom_nav.dart';
import 'package:google_fonts/google_fonts.dart';

class PesanView extends StatefulWidget {
  const PesanView({super.key});

  @override
  State<PesanView> createState() => _PesanViewState();
}

class _PesanViewState extends State<PesanView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFE4F0), // pink dashboard
              Color(0xFFE9E2FF), // ungu dashboard
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              /// APP BAR (SAMA DASHBOARD)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Riwayat Transaksi",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF7B2CBF),
                      ),
                    ),
                    _circleIcon(
                      icon: Icons.search,
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              /// STATUS CARD
              Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.12),
                      blurRadius: 14,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check_circle_rounded,
                        color: Colors.green.shade600,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Transaksi Selesai",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              /// LIST PESANAN
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: [
                    _buildCardPesanan(
                      toko: "Sunlight Official",
                      judul:
                          "Sunlight Pencuci Piring Jeruk Nipis 800ml",
                      sub: "Sabun Cuci Piring Anti Bakteri",
                      jumlah: "2",
                      total: "Rp 87.500",
                      imagePath: "assets/Sunlight.jpg",
                    ),
                    _buildCardPesanan(
                      toko: "Dettol Indonesia",
                      judul:
                          "Sabun Mandi Batang Dettol Original 70g",
                      sub: "Menghilangkan Kuman & Bakteri",
                      jumlah: "10",
                      total: "Rp 50.000",
                      imagePath: "assets/Detol.jpg",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(1),
    );
  }

  /// ICON BULAT (KONSISTEN DASHBOARD)
  Widget _circleIcon({required IconData icon, VoidCallback? onTap}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.15),
            blurRadius: 10,
          ),
        ],
      ),
      child: IconButton(
        onPressed: onTap,
        icon: Icon(icon, color: const Color(0xFF7B2CBF)),
      ),
    );
  }

  /// CARD PESANAN
  Widget _buildCardPesanan({
    required String toko,
    required String judul,
    required String sub,
    required String jumlah,
    required String total,
    required String imagePath,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            /// TOKO
            Row(
              children: [
                Icon(Icons.storefront_rounded,
                    color: Colors.pink.shade400, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    toko,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.pink.shade200,
                        Colors.purple.shade200,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "Selesai",
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(height: 26),

            /// PRODUK
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    imagePath,
                    width: 74,
                    height: 74,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        judul,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        sub,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "x$jumlah",
                            style: GoogleFonts.poppins(
                              color: Colors.black54,
                            ),
                          ),
                          Text(
                            total,
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.pink.shade400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Divider(height: 26),

            /// ACTION BUTTON
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _actionButton(
                  label: "Beri Nilai",
                  isPrimary: false,
                ),
                const SizedBox(width: 10),
                _actionButton(
                  label: "Beli Lagi",
                  isPrimary: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// BUTTON (SAMA DASHBOARD)
  Widget _actionButton({
    required String label,
    required bool isPrimary,
  }) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
      decoration: BoxDecoration(
        gradient: isPrimary
            ? const LinearGradient(
                colors: [
                  Color(0xFFF284C3),
                  Color(0xFF9D4EDD),
                ],
              )
            : null,
        color: isPrimary ? null : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF9D4EDD),
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color:
              isPrimary ? Colors.white : const Color(0xFF9D4EDD),
        ),
      ),
    );
  }
}
