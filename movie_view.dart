import 'package:flutter/material.dart';
import 'package:flutter_application_5/widgets/bottom_nav.dart';
import 'package:google_fonts/google_fonts.dart';

class MovieView extends StatefulWidget {
  const MovieView({super.key});

  @override
  State<MovieView> createState() => _MovieViewState();
}

class _MovieViewState extends State<MovieView> {
  final List<Map<String, String>> produk = [
    {
      "nama": "POP MART Hirono Road Journal Series",
      "harga": "Rp 159.000",
      "lokasi": "KAB. TANGERANG",
      "terjual": "26 terjual",
      "gambar": "assets/Rona_Conceller.png"
    },
    {
      "nama": "Mad For Makeup Pearlfect Cover",
      "harga": "Rp 104.720",
      "lokasi": "KOTA JAKARTA",
      "terjual": "189 terjual",
      "gambar": "assets/Rona_LipTint.png"
    },
    {
      "nama": "Skechers Unisex Backpack - Beige",
      "harga": "Rp 284.328",
      "lokasi": "KOTA SURABAYA",
      "terjual": "151 terjual",
      "gambar": "assets/Rona_Primer.png"
    },
    {
      "nama": "H&M Wanita Sweatshirt Detail",
      "harga": "Rp 279.944",
      "lokasi": "KAB. BEKASI",
      "terjual": "24 terjual",
      "gambar": "assets/Rona_Mascara.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFF1F7), // sama kayak Dashboard
              Color(0xFFF3EEFF),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// APP BAR CUSTOM (SAMA STYLE DASHBOARD)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                child: Text(
                  "Data Produk",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF7B2CBF),
                  ),
                ),
              ),

              /// GRID PRODUK
              Expanded(
                child: GridView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.68,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: produk.length,
                  itemBuilder: (context, index) {
                    return _cardProduk(produk[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(1),
    );
  }

  /// CARD PRODUK (STYLE DASHBOARD)
  Widget _cardProduk(Map<String, String> item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// IMAGE
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(22),
            ),
            child: Image.asset(
              item['gambar']!,
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 140,
                color: Colors.grey.shade200,
                child: const Icon(Icons.image, color: Colors.purple),
              ),
            ),
          ),

          /// CONTENT
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['nama']!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),

                Text(
                  item['harga']!,
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF9B5DE5),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 6),

                /// BADGE
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFAFCC),
                        Color(0xFFCDB4DB),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "Produk Baru",
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    const Icon(Icons.location_on,
                        size: 12, color: Colors.grey),
                    const SizedBox(width: 2),
                    Expanded(
                      child: Text(
                        item['lokasi']!,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                Text(
                  item['terjual']!,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    color: Colors.grey,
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
