import 'package:flutter/material.dart';
import 'detay_sayfasi.dart';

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
    resimUrl: "assets/piramit.png",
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
    resimUrl: "assets/asmabahceleri.png",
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
    resimUrl: "assets/artemistapinagi.png",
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
    resimUrl: "assets/zeusheykeli.png",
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
    resimUrl: "assets/MausoleumHalicarnassus.png",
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
    resimUrl: "assets/ColossusRhodes.png",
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
    resimUrl: "assets/iskenderiyefeneri.png",
    aciklama:
        "Dünyanın ilk büyük deniz feneridir.",
    mimariDetay:
        "3 katlı dev taş yapı ve aynalı ışık sistemi vardır.",
    bilimselGercek:
        "Işığın 50 km uzaklıktan görülebildiği hesaplanmıştır.",
  ),
];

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