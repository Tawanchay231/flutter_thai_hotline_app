import 'package:flutter/material.dart';
import 'sub_a_home_ui.dart';
import 'sub_b_home_ui.dart';
import 'sub_c_home_ui.dart';
import 'sub_d_home_ui.dart';
import 'about_ui.dart';

class HomeUI extends StatelessWidget {
  const HomeUI({super.key});

  Widget menuCard(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      Widget page,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(15),
          leading: CircleAvatar(
            backgroundColor: color,
            radius: 25,
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          trailing: const Icon(Icons.arrow_forward_ios),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thai Hotline"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutUI()),
              );
            },
          )
        ],
      ),

      body: ListView(
        children: [

          const SizedBox(height: 15),

          menuCard(
            context,
            "แจ้งเหตุฉุกเฉิน",
            Icons.warning,
            Colors.red,
            const SubAHomeUI(),
          ),

          menuCard(
            context,
            "หน่วยงานรัฐ",
            Icons.account_balance,
            Colors.green,
            const SubBHomeUI(),
          ),

          menuCard(
            context,
            "ธนาคาร",
            Icons.account_balance_wallet,
            Colors.orange,
            const SubCHomeUI(),
          ),

          menuCard(
            context,
            "โทรคมนาคม",
            Icons.phone_android,
            Colors.purple,
            const SubDHomeUI(),
          ),

          const SizedBox(height: 20),

        ],
      ),
    );
  }
}