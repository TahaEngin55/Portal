import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:samportal/WebView.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  int currentIndex = 0;

  final List<String> sliderImages = [
    "assets/samulastalep.jpg",
    "assets/1920x1080.jpg",
    "assets/CMS copy.jpg",
    "assets/GOLF copy.jpg",
    "assets/Kariyer merkezi copy.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                children: [
                  Image.asset(
                    "assets/samsunbsb.png",
                    width: width * 0.55,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 20),

                  Container(
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        hintText: "Ara...",
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.only(top: 8),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            CarouselSlider(
              options: CarouselOptions(
                height: width * 0.60,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.9,
              ),
              items: sliderImages.map((url) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(url, fit: BoxFit.cover, width: width),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: 0.68,
                children: [
                  smallAppCard(
                    "İKYS",
                    "assets/ikys.png",
                    width,
                    "https://ikys.samsun.bel.tr/Auth/Index",
                  ),
                  smallAppCard(
                    "Birimler",
                    "assets/uygulamalar.png",
                    width,
                    "https://samsun.bel.tr/birimler",
                  ),
                  smallAppCard(
                    "İndirim",
                    "assets/indirimanlasmalari.png",
                    width,
                    "https://portal.samsun.bel.tr/indirim-anlasmalari.php",
                  ),
                  smallAppCard(
                    "Sorular",
                    "assets/sikcasorulansorular.png",
                    width,
                    "https://portal.samsun.bel.tr/sikca-sorulan-sorular.php",
                  ),

                  smallAppCard(
                    "E-DERGİ",
                    "assets/edergi.png",
                    width,
                    "https://samsunedergi.com/",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Haberler",
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            newsCard(
              "assets/yaslievi.jpg",
              "Büyükşehirimizin Geleceği İçin",
              "Hizmette sınır tanımıyoruz.",
              width,
            ),

            newsCard(
              "assets/asci.jpg",
              "Aşçı Eğitimlerimiz Başladı",
              "Kayıtları E-Devlet üzerinden yapabilirsiniz.",
              width,
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget smallAppCard(
    String title,
    String iconPath,
    double width,
    String link,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return WebViewPage(url: link, title: title);
            },
          ),
        );
      },
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Image.asset(
              iconPath,
              width: width * 0.10,
              height: width * 0.10,
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget newsCard(
    String imagePath,
    String title,
    String subtitle,
    double width,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.asset(imagePath, fit: BoxFit.cover),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: width * 0.045,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: width * 0.035,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
