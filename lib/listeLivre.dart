import 'package:firstapp/Livre.dart';
import 'package:firstapp/LivreDetails.dart';
import 'package:firstapp/LoginPage.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LivreListe extends StatefulWidget {
  const LivreListe({super.key});

  @override
  State<LivreListe> createState() => _LivreListeState();
}

class _LivreListeState extends State<LivreListe> {
  List<Livre> livres = [
    Livre(
      "Flutter pour débutants",
      "Kenza Dupont",
      "Introduction complète à Flutter pour apprendre les bases du développement mobile.",
      "https://picsum.photos/200/300?1",
    ),
    Livre(
      "Dart avancé",
      "Ramata Martin",
      "Concepts avancés du langage Dart pour aller plus loin.",
      "https://picsum.photos/200/300?2",
    ),
    Livre(
      "Architecture mobile",
      "Sebastian Diallo",
      "Les bonnes pratiques d'architecture pour les applications mobiles.",
      "https://picsum.photos/200/300?3",
    ),
    Livre(
      "Design d'interface",
      "Modibo Keita",
      "Créer des interfaces utilisateur modernes et ergonomiques.",
      "https://picsum.photos/200/300?4",
    ),
  ];

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // efface isLoggedIn, email, etc.

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des livres"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: livres.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) =>
                      LivreDetails(livre: livres[index]),
                ),
              );
            },
            child: Card(
              elevation: 10,
              child: ListTile(
                leading: Image.network(livres[index].imageUrl),
                title: Text(livres[index].titre),
                subtitle: Text(livres[index].auteur),
              ),
            ),
          );
        },
      ),
    );
  }
}