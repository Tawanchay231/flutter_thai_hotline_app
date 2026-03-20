import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUI extends StatelessWidget {
  const SubAHomeUI({super.key});

  Future<void> callNumber(String number) async {
    final Uri phone = Uri(scheme: 'tel', path: number);
    await launchUrl(phone);
  }

  Widget hotline(String name, String number, String image) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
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
        trailing: const Icon(Icons.call, color: Colors.red),
        onTap: () => callNumber(number),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("แจ้งเหตุฉุกเฉิน"),
        backgroundColor: Colors.red,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),
          hotline("เหตุด่วนเหตุร้าย", "191", "191"),
          hotline("อุบัติเหตุ/เจ็บป่วยฉุกเฉิน", "1669", "1669"),
          hotline("ดับเพลิง", "199", "199"),
          hotline("ตำรวจท่องเที่ยว", "1155", "1155"),
          hotline("ตำรวจทางหลวง", "1193", "1193"),
          hotline("อุบัติเหตุทางน้ำ", "1196", "1196"),
          hotline("ศูนย์ความปลอดภัยคมนาคม", "1356", "1356"),
          hotline("แพทย์ฉุกเฉิน", "1554", "1554"),
          hotline("แจ้งวัตถุต้องสงสัย", "1646", "1646"),
        ],
      ),
    );
  }
}