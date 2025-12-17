import 'package:firstapp/Livre.dart';
import 'package:flutter/material.dart';

class LivreDetails extends StatelessWidget {
  const LivreDetails({super.key, required this.livre});
  final Livre livre;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(livre.titre)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                livre.imageUrl,
                height: 200,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Titre : ${livre.titre}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Auteur : ${livre.auteur}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            const Text(
              "Description :",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(livre.description),
          ],
        ),
      ),
    );
  }
}