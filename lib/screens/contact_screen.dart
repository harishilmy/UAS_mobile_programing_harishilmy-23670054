import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kontak')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.chat, color: Colors.green),
            title: const Text('WhatsApp'),
            subtitle: const Text('081225273317'),
            onTap: () =>
                _launchUrl('https://wa.me/6281225273317'),
          ),
          ListTile(
            leading: const Icon(Icons.email, color: Colors.red),
            title: const Text('Email'),
            subtitle: const Text('harishilmy71@gmail.com'),
            onTap: () =>
                _launchUrl('mailto:harishilmy71@gmail.com'),
          ),
        ],
      ),
    );
  }
}
