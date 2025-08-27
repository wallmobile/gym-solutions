import 'package:flutter/material.dart';

class CertificateScreen extends StatelessWidget {
  const CertificateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Certificates & Awards'),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            CertificateBox(imagePath: 'assets/images/dc1.png'),
            SizedBox(height: 20),
            CertificateBox(imagePath: 'assets/images/dc2.jpeg'),
          ],
        ),
      ),
    );
  }
}

class CertificateBox extends StatelessWidget {
  final String imagePath;

  const CertificateBox({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 336,  // Width of the box
      height: 248, // Height of the box
      decoration: BoxDecoration(
        color: Colors.grey[300], // Background color when no image is loaded
        borderRadius: BorderRadius.circular(10.0), // Rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: Offset(2, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.0),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover, // Makes sure the image covers the entire box
        ),
      ),
    );
  }
}
