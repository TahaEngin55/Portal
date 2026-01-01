import 'package:flutter/material.dart';

class HizmetTalebiPage extends StatefulWidget {
  const HizmetTalebiPage({super.key});

  @override
  State<HizmetTalebiPage> createState() => _HizmetTalebiPageState();
}

class _HizmetTalebiPageState extends State<HizmetTalebiPage> {
  final adController = TextEditingController();
  final soyadController = TextEditingController();
  final telefonController = TextEditingController();
  final istekController = TextEditingController();

  String? secilenKonu;

  final List<String> konular = [
    "İkys Talebi",
    "Bilgi İşlem Talebi",
    "Makine İkmal Talebi",
    "Destek Hizmetleri Talebi",
    "İmar ve Şehircilik Talebi",
    "Sağlık ve Sosyal Hizmetler Talebi",
    "Kırsal Hizmetler Talebi",
    "Fen İşleri Talebi",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 25),
                child: Column(
                  children: [Image.asset("assets/samsunbsb.png", height: 85)],
                ),
              ),

              const Text(
                "Hizmet Talebi",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    children: [
                      belediyeText("Ad"),
                      belediyeInput(
                        controller: adController,
                        hint: "Adınızı yazın",
                      ),

                      const SizedBox(height: 15),

                      belediyeText("Soyad"),
                      belediyeInput(
                        controller: soyadController,
                        hint: "Soyadınızı yazın",
                      ),

                      const SizedBox(height: 15),

                      belediyeText("Telefon Numarası"),
                      belediyeInput(
                        controller: telefonController,
                        hint: "05xx xxx xx xx",
                        inputType: TextInputType.phone,
                      ),

                      const SizedBox(height: 15),

                      belediyeText("Konu"),
                      DropdownButtonFormField(
                        decoration: belediyeDropdownDecoration(),
                        hint: const Text("Konu seçin"),
                        dropdownColor: Colors.white,
                        value: secilenKonu,
                        items: konular.map((k) {
                          return DropdownMenuItem(value: k, child: Text(k));
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            secilenKonu = value;
                          });
                        },
                      ),

                      const SizedBox(height: 15),

                      if (secilenKonu != null)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            belediyeText("İstek / Açıklama"),
                            TextField(
                              controller: istekController,
                              maxLines: 4,
                              decoration: InputDecoration(
                                hintText: "Talebinizi detaylı olarak yazın...",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                filled: true,
                                fillColor: const Color(0xfff2f2f2),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      print("Ad: ${adController.text}");
                      print("Soyad: ${soyadController.text}");
                      print("Telefon: ${telefonController.text}");
                      print("Konu: $secilenKonu");
                      print("Talep: ${istekController.text}");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Gönder",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget belediyeText(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget belediyeInput({
    required TextEditingController controller,
    required String hint,
    TextInputType inputType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: inputType,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xfff2f2f2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  InputDecoration belediyeDropdownDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xfff2f2f2),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    );
  }
}
