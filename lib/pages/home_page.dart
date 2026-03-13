import 'package:flutter/material.dart';
import 'about_page.dart';
import 'login_page.dart';
import 'order_page.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});

  static const Color mainGreen = Color.fromARGB(255, 30, 163, 0);

  final List<Map<String, dynamic>> menuList = const [
    {
      'nama': 'Nasi Goreng',
      'harga': 15000,
      'gambar': 'assets/images/piring.jfif',
    },
    {
      'nama': 'Mie Ayam',
      'harga': 12000,
      'gambar': 'assets/images/piring.jfif',
    },
    {
      'nama': 'Sate Ayam',
      'harga': 20000,
      'gambar': 'assets/images/piring.jfif',
    },
    {
      'nama': 'Bakso',
      'harga': 10000,
      'gambar': 'assets/images/piring.jfif',
    },
    {
      'nama': 'Soto Ayam',
      'harga': 13000,
      'gambar': 'assets/images/piring.jfif',
    },
    {
      'nama': 'Gado-Gado',
      'harga': 14000,
      'gambar': 'assets/images/piring.jfif',
    },
  ];

  void logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        actions: [
          IconButton(
            onPressed: () => logout(context),
            icon: const Icon(Icons.logout),
            color: Colors.red,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            const SizedBox(height: 6),
            Text(
              'Selamat Datang, $username!',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutPage()),
                );
              },
              child: const Text(
                'Klik untuk ke halaman About',
                style: TextStyle(
                  color: mainGreen,
                  fontSize: 16,
                ),
              ),
            ),

            const SizedBox(height: 18),
            const Text(
              'Daftar Menu:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            Expanded(
              child: ListView.builder(
                itemCount: menuList.length,
                itemBuilder: (context, index) {
                  final item = menuList[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            item['gambar'],
                            width: 90,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['nama'],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Rp ${item['harga']}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),

                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OrderPage(
                                  namaMenu: item['nama'],
                                  hargaMenu: item['harga'],
                                  gambarMenu: item['gambar'],
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: mainGreen,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(22),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 12,
                            ),
                          ),
                          child: const Text(
                            'Pesan',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}