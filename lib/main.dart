import 'package:flutter/material.dart';

void main() {
  runApp(const YediHarikaApp());
}

class Harika {
  final String isim;
  final String konum;
  final String yil;
  final String resimUrl;
  final String aciklama;
  final String mimariDetay;
  final String bilimselGercek;

  const Harika({
    required this.isim,
    required this.konum,
    required this.yil,
    required this.resimUrl,
    required this.aciklama,
    required this.mimariDetay,
    required this.bilimselGercek,
  });
}

const List<Harika> harikalarListesi = [
  Harika(
    isim: "Keops Piramidi",
    konum: "Mısır",
    yil: "M.Ö. 2560",
    resimUrl:
        "https://upload.wikimedia.org/wikipedia/commons/e/e7/Great_Pyramid_of_Giza_-_Pyramid_of_Khufu.jpg",
    aciklama:
        "Antik dünyanın en büyük piramididir ve günümüze ulaşan tek dünya harikasıdır.",
    mimariDetay:
        "2.3 milyon taş bloktan oluşur. Her biri tonlarca ağırlıktadır.",
    bilimselGercek:
        "İç sıcaklığı yıl boyunca 20°C sabittir ve astronomik hizalanma içerir.",
  ),
  Harika(
    isim: "Babil Asma Bahçeleri",
    konum: "Irak",
    yil: "M.Ö. 600",
    resimUrl:
        "https://upload.wikimedia.org/wikipedia/commons/a/ae/Hanging_Gardens_of_Babylon.jpg",
    aciklama:
        "Efsanevi bir yapıdır, varlığı kesin değildir ancak antik kaynaklarda anlatılır.",
    mimariDetay:
        "Katlı teras sistemi ve su yalıtım teknolojisi kullanılmıştır.",
    bilimselGercek:
        "Sulama sistemi hâlâ tam olarak çözülememiştir.",
  ),
  Harika(
    isim: "Artemis Tapınağı",
    konum: "Efes - Türkiye",
    yil: "M.Ö. 550",
    resimUrl:
        "https://upload.wikimedia.org/wikipedia/commons/f/f3/Templo-Artemisa-Efeso-2017.jpg",
    aciklama:
        "Antik dünyanın en büyük mermer tapınaklarından biridir.",
    mimariDetay:
        "127 dev sütun ile inşa edilmiştir.",
    bilimselGercek:
        "Deprem etkisini azaltan bataklık zemin üzerine kurulmuştur.",
  ),
  Harika(
    isim: "Zeus Heykeli",
    konum: "Yunanistan",
    yil: "M.Ö. 435",
    resimUrl:
        "https://im.haberturk.com/l/2025/08/18/ver1755526710/3815561/jpg/960x540",
    aciklama:
        "Altın ve fildişinden yapılmış dev Zeus heykelidir.",
    mimariDetay:
        "12 metre yüksekliğinde oturur pozisyondadır.",
    bilimselGercek:
        "Nem kontrolü için özel yağlama sistemi kullanılmıştır.",
  ),
  Harika(
    isim: "Halikarnas Mozolesi",
    konum: "Bodrum - Türkiye",
    yil: "M.Ö. 351",
    resimUrl:
        "https://upload.wikimedia.org/wikipedia/commons/6/66/Mausoleum_of_Halicarnassus.jpg",
    aciklama:
        "Kral Mausolos için yapılmış dev mezar anıtıdır.",
    mimariDetay:
        "Yunan, Mısır ve Anadolu mimarisinin birleşimidir.",
    bilimselGercek:
        "Depreme dayanıklı katmanlı taş sistemi kullanılmıştır.",
  ),
  Harika(
    isim: "Rodos Heykeli",
    konum: "Yunanistan",
    yil: "M.Ö. 282",
    resimUrl:
        "https://upload.wikimedia.org/wikipedia/commons/a/a6/Colossus_of_Rhodes_1745.jpg",
    aciklama:
        "Güneş tanrısı Helios’a adanmış dev bronz heykeldir.",
    mimariDetay:
        "İç iskeletli bronz yapı sistemi vardır.",
    bilimselGercek:
        "Rüzgar yükü hesaplamaları oldukça gelişmiştir.",
  ),
  Harika(
    isim: "İskenderiye Feneri",
    konum: "Mısır",
    yil: "M.Ö. 285",
    resimUrl:
        "https://upload.wikimedia.org/wikipedia/commons/3/3b/Lighthouse_of_Alexandria_in_Changsha.jpg",
    aciklama:
        "Dünyanın ilk büyük deniz feneridir.",
    mimariDetay:
        "3 katlı dev taş yapı ve aynalı ışık sistemi vardır.",
    bilimselGercek:
        "Işığın 50 km uzaklıktan görülebildiği hesaplanmıştır.",
  ),
];

class YediHarikaApp extends StatelessWidget {
  const YediHarikaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const AnaSayfa(),
    );
  }
}

class AnaSayfa extends StatelessWidget {
  const AnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://cgtnturkcom.teimg.com/crop/1280x720/cgtnturk-com/uploads/2025/07/dunya.jpg",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withValues(alpha: 0.6),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.public,
                  size: 100,
                  color: Colors.amber,
                ),
                const SizedBox(height: 20),
                const Text(
                  " ANTİK DÜNYANIN\n7 HARİKASI",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                    shadows: [
                      Shadow(
                        blurRadius: 10,
                        color: Colors.black,
                        offset: Offset(2, 2),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ListeSayfasi(),
                      ),
                    );
                  },
                  child: const Text("KEŞFET"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ListeSayfasi extends StatelessWidget {
  const ListeSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("7 Harika")),
      body: ListView.builder(
        itemCount: harikalarListesi.length,
        itemBuilder: (context, i) {
          final h = harikalarListesi[i];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.temple_hindu),
              title: Text(h.isim),
              subtitle: Text(h.konum),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetaySayfasi(harika: h),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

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
              child: Image.network(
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
                  const SizedBox(height: 30),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}