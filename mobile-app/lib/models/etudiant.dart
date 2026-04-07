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