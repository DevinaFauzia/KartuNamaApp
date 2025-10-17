import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const KartuNamaApp());
}

class KartuNamaApp extends StatelessWidget {
  const KartuNamaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Kartu Nama Digital",
      home: KartuNamaScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class KartuNamaScreen extends StatelessWidget {
  const KartuNamaScreen({super.key});

  void _launchInstagram() async {
    final Uri url = Uri.parse('https://instagram.com/mightdvna');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  void _launchGitHub() async {
    final Uri url = Uri.parse('https://github.com/DevinaFauzia');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent.shade100,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const CircleAvatar(
              radius: 70,
              backgroundImage: NetworkImage(
                "https://images.unsplash.com/photo-1518791841217-8f162f1e1131?auto=format&fit=crop&w=800&q=80",
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Devina Fauzia Sari Efendi",
              style: GoogleFonts.montserrat(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              "Mahasiswa Teknik Informatika",
              style: GoogleFonts.montserrat(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
            const SizedBox(
              height: 40,
              width: 200,
              child: Divider(
                color: Colors.white70,
                thickness: 1,
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
              child: const ListTile(
                leading: Icon(Icons.phone, color: Colors.pinkAccent),
                title: Text("081112223344"),
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
              child: const ListTile(
                leading: Icon(Icons.mail, color: Colors.pinkAccent),
                title: Text("devinaftunsur@gmail.com"),
              ),
            ),
            GestureDetector(
              onTap: _launchInstagram,
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                child: const ListTile(
                  leading: Icon(Icons.camera_alt, color: Colors.pinkAccent),
                  title: Text("@mightdvna"),
                  trailing: Icon(Icons.arrow_forward_ios, color: Colors.pinkAccent),
                ),
              ),
            ),
            GestureDetector(
              onTap: _launchGitHub,
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                child: const ListTile(
                  leading: Icon(Icons.code, color: Colors.pinkAccent),
                  title: Text("DevinaFauzia"),
                  trailing: Icon(Icons.arrow_forward_ios, color: Colors.pinkAccent),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

