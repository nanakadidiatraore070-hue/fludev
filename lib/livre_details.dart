import 'package:flutter/material.dart';
import 'models/livre.dart';

class LivreDetails extends StatelessWidget {
  final Livre livre;

  const LivreDetails({super.key, required this.livre});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(livre.titre)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Titre : ${livre.titre}",
                style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 15),
            Text("Auteur : ${livre.auteur}"),
            const SizedBox(height: 12),
            const Text("Description :"),
            Text(livre.description),
          ],
        ),
      ),
    );
  }
}
