import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Modèle de données
class Etudiant {
  final String cin;
  final String nom;
  final String dateNaissance;

  Etudiant({required this.cin, required this.nom, required this.dateNaissance});

  factory Etudiant.fromJson(Map<String, dynamic> json) {
    return Etudiant(
      cin: json['cin'],
      nom: json['nom'],
      dateNaissance: json['dateNaissance'],
    );
  }
}

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion Étudiants',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ListeEtudiants(),
    );
  }
}

class ListeEtudiants extends StatefulWidget {
  const ListeEtudiants({super.key});

  @override
  State<ListeEtudiants> createState() => _ListeEtudiantsState();
}

class _ListeEtudiantsState extends State<ListeEtudiants> {
  // On utilise le port 8081 et l'IP de l'émulateur Android
  final String apiUrl = "http://10.0.2.2:8081/api/etudiants";

  Future<List<Etudiant>> fetchEtudiants() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        return jsonResponse.map((data) => Etudiant.fromJson(data)).toList();
      } else {
        throw Exception('Erreur serveur: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Impossible de contacter l\'API : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mes Étudiants (Port 8081)")),
      body: FutureBuilder<List<Etudiant>>(
        future: fetchEtudiants(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Erreur: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Aucun étudiant trouvé."));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final etudiant = snapshot.data![index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(etudiant.nom),
                  subtitle: Text("CIN: ${etudiant.cin}"),
                  trailing: Text(etudiant.dateNaissance),
                ),
              );
            },
          );
        },
      ),
    );
  }
}