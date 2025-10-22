import 'package:flutter/material.dart';

void main() {
  runApp(const FlowerApp());
}

// Widget utama (Stateless)
class FlowerApp extends StatelessWidget {
  const FlowerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Biodata Bunga',
      home: const FlowerPage(),
    );
  }
}

// Widget dengan state (Stateful)
class FlowerPage extends StatefulWidget {
  const FlowerPage({super.key});

  @override
  State<FlowerPage> createState() => _FlowerPageState();
}

class _FlowerPageState extends State<FlowerPage> {
  int index = 0;

  final List<Map<String, String>> flowers = [
    {
      "nama": "Lily",
      "asal": "Berbagai wilayah (Genus Lilium)",
      "makna": "Simbol kemurnian, kesucian, dan kehidupan baru",
      "warna_populer": "Putih, kuning, merah muda",
      "musim_mekar": "Musim panas",
      "jenis": "Lilium candidum (Lily putih), Lilium longiflorum",
      "tinggi_tanaman": "Sekitar 60-180 cm",
      "fakta_unik":
          "Bunga lily sering digunakan dalam upacara keagamaan dan pernikahan karena dianggap suci.",
      "gambarLokal": "assets/images/lily.jpg",
    },
    {
      "nama": "Mawar",
      "asal": "Asia dan Timur Tengah",
      "makna": "Melambangkan cinta dan keindahan",
      "warna_populer": "Merah, putih, kuning, oranye",
      "musim_mekar": "Sepanjang tahun (tergantung iklim)",
      "jenis": "Rosa damascena, Rosa gallica, Rosa chinensis",
      "tinggi_tanaman": "30-200 cm",
      "fakta_unik":
          "Minyak mawar (rose oil) digunakan dalam parfum mahal karena aromanya yang khas.",
      "gambarLokal": "assets/images/mawar.jpg",
    },
    {
      "nama": "Sakura",
      "asal": "Jepang",
      "makna": "Simbol kehidupan dan keindahan yang sementara",
      "warna_populer": "Merah muda dan putih",
      "musim_mekar": "Musim semi (Maret-April)",
      "jenis": "Prunus serrulata",
      "tinggi_tanaman": "4-12 meter",
      "fakta_unik":
          "Festival Hanami di Jepang dirayakan setiap tahun untuk menikmati keindahan bunga sakura yang mekar.",
      "gambarInternet": "https://news.mapcamera.com/media/22/IMG_1405-2.jpg",
    },
    {
      "nama": "Sunflower",
      "asal": "Amerika Utara",
      "makna": "Simbol kebahagiaan, kehangatan, kesetiaan, dan harapan",
      "warna_populer": "Kuning cerah",
      "musim_mekar": "Musim panas",
      "jenis": "Helianthus annuus",
      "tinggi_tanaman": "1-3 meter",
      "fakta_unik":
          "Bunga matahari selalu menghadap ke arah matahari (heliotropisme) dan bijinya digunakan untuk menghasilkan minyak bergizi tinggi.",
      "gambarLokal": "assets/images/sunflower.jpg",
    },
    {
      "nama": "Tulip",
      "asal": "Asia Tengah dan Belanda",
      "makna": "Melambangkan kasih sayang dan keanggunan",
      "warna_populer": "Merah, kuning, ungu, putih",
      "musim_mekar": "Musim semi",
      "jenis": "Tulipa gesneriana",
      "tinggi_tanaman": "10-70 cm",
      "fakta_unik":
          "Pada abad ke-17, Belanda mengalami 'Tulip Mania', ketika harga tulip sangat tinggi hingga dianggap lebih berharga dari emas.",
      "gambarInternet": "https://cdn.wallpapersafari.com/82/55/gHWmlP.jpg",
    },
  ];

  void gantiBunga() {
    setState(() {
      index = (index + 1) % flowers.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bunga = flowers[index];

    return Scaffold(
      appBar: AppBar(
        title: Text('Biodata Bunga: ${bunga['nama']}'),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          // supaya konten bisa discroll
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    if (bunga['gambarLokal'] != null)
                      Image.asset(
                        bunga['gambarLokal']!,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    if (bunga['gambarInternet'] != null)
                      Image.network(
                        bunga['gambarInternet']!,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.local_florist, color: Colors.pink),
                        const SizedBox(width: 8),
                        Text(
                          bunga['nama'] ?? '-',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.pink,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),

              // Informasi bunga (semua deskripsi)
              _infoText("Asal", bunga['asal']),
              _infoText("Makna", bunga['makna']),
              _infoText("Warna Populer", bunga['warna_populer']),
              _infoText("Musim Mekar", bunga['musim_mekar']),
              _infoText("Jenis", bunga['jenis']),
              _infoText("Tinggi Tanaman", bunga['tinggi_tanaman']),
              _infoText("Fakta Unik", bunga['fakta_unik']),

              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: gantiBunga,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'Ganti Bunga 🌸',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi bantu untuk menampilkan teks informasi dengan label tebal
  Widget _infoText(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$label: ",
              style: const TextStyle(
                fontWeight: FontWeight.bold, // 🔹 Bagian label jadi bold
                color: Colors.black,
                fontSize: 16,
              ),
            ),
            TextSpan(
              text: value ?? '-',
              style: const TextStyle(color: Colors.black, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
