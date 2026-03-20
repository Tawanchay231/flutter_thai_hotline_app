import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubCHomeUI extends StatelessWidget {
  const SubCHomeUI({super.key});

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
        trailing: const Icon(Icons.call, color: Colors.orange),
        onTap: () => callNumber(number),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ธนาคาร"),
        backgroundColor: Colors.orange,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),
          hotline("ธนาคารกรุงเทพ", "1333", "bbl"),
          hotline("ออมสิน", "1115", "gsb"),
          hotline("กรุงไทย", "02 111 1111", "ktb"),
          hotline("กรุงศรี", "1572", "krungsri"),
          hotline("กสิกรไทย", "02 888 8888", "kbank"),
          hotline("ไทยพาณิชย์", "02 777 7777", "scb"),
          hotline("UOB", "02 285 1555", "uob"),
          hotline("CIMB Thai", "02 626 7777", "cimb"),
        ],
      ),
    );
  }
}