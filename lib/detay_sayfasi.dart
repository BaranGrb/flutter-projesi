import 'package:flutter/material.dart';
import 'liste_sayfasi.dart';

class DetaySayfasi extends StatelessWidget {
  final Harika harika;

  const DetaySayfasi({super.key, required this.harika});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(harika.isim)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 8,
              child: Image.asset(
              harika.resimUrl,
              fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    harika.isim,
                    style: const TextStyle(
                        fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  Text("📍 ${harika.konum} | 🕰 ${harika.yil}"),
                  const SizedBox(height: 10),
                  Text(harika.aciklama),
                  const SizedBox(height: 10),
                  Text("🏗 MİMARİ:\n${harika.mimariDetay}"),
                  const SizedBox(height: 10),
                  Text("🔬 BİLİMSEL:\n${harika.bilimselGercek}"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}