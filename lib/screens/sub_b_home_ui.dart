import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubBHomeUI extends StatelessWidget {
  const SubBHomeUI({super.key});

  Future<void> callNumber(String number) async {
    final Uri phone = Uri(scheme: 'tel', path: number);
    await launchUrl(phone);
  }

  Widget hotline(String name, String number, String image) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.white,
          child: Image.asset(
            'assets/images/$image.png',
            width: 28,
            errorBuilder: (context, error, stackTrace) {
              return Image.asset(
                'assets/images/$image.jpg',
                width: 28,
              );
            },
          ),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(number),
        trailing: const Icon(Icons.call, color: Colors.green),
        onTap: () => callNumber(number),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("หน่วยงานรัฐ"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),
          hotline("การไฟฟ้านครหลวง", "1130", "mea"),
          hotline("การไฟฟ้าส่วนภูมิภาค", "1129", "pea"),
          hotline("ไฟฟ้านครหลวง", "1416", "mea"),
          hotline("การประปานครหลวง", "1125", "mwa"),
          hotline("การประปาส่วนภูมิภาค", "1662", "pwa"),
        ],
      ),
    );
  }
}