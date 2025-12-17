import 'package:flutter/material.dart';
import 'login_page.dart';
import 'livre_details.dart';
import 'models/livre.dart';
import 'session.dart';

class LivreList extends StatelessWidget {
  const LivreList({super.key});

  @override
  Widget build(BuildContext context) {
    List<Livre> livres = [
      Livre("le livre de la jungle", "camara aly", "savoir comment les animaux vivent"),
      Livre("Programmation orientee objet", "jean francois", "comment sa fonctionne"),
      Livre("Programmation Mobile", "Mr cisse", "Cours mobile complet"),
      Livre("les bases sur vs code", "Google", "Apprendre vs pas a pas"),
      Livre("Marketing", "Bosse jean ", "les notions marketing en poche"),
      Livre("Flutter ", "seydou diallo", "Apprendre Flutter pas à pas"),
       Livre("gestion informatique", "abdoul samake", "Methode agile"),
    ];

    void logout() {
      isConnected = false;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Librairie"),
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: livres.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(livres[index].titre),
              subtitle: Text(livres[index].auteur),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        LivreDetails(livre: livres[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
