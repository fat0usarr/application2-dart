import 'package:app1/models/enseignant.dart';
import 'package:app1/models/etudiant.dart';
import 'package:app1/services/api_services.dart';

Future<void> main() async {
  print("salut le monde!");

  // Création d'un étudiant avec paramètres nommés
  Etudiant e = Etudiant(
    matricule: 3000,
    prenom: "fatou",
    note: 18.4,
    nom: "sarr",
  );

  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);

  print("_" * 100);

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  const annee = 2026;
  print("l'annee est : $annee");

  print("_" * 100);

  e.moyenne = 18.4;
  print(e.moyenne);

  print(e.toString());

  print("_" * 100);
  print(e);

  // Map d'étudiant
  Map<String, dynamic> etudiant = {
    "prenom": "abdou",
    "nom": "diop",
    "matricule": 5600,
    "moyenne": 18,
    "note": 18.75,
  };

  print("_" * 100);
  print("Affichage du map");

  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["moyenne"]);
  print(etudiant["note"]);

  // Création de e2 avec les bonnes valeurs
  Etudiant e2 = Etudiant(
    prenom: etudiant["prenom"],
    nom: etudiant["nom"],
    matricule: etudiant["matricule"],
    note: etudiant["note"],
  );

  print("_" * 100);
  print("Affichage de e2");
  print("Prénom: ${e2.prenom}");
  print("Nom: ${e2.nom}");
  print("Matricule: ${e2.matricule}");
  print("Note: ${e2.note}");

  print("_" * 100);
  print("la methode FROM MAP");

  Etudiant e3 = Etudiant.fromMap(etudiant);
  e3.moyenne = 19;
  print(e3.toString());

  // Liste d'étudiants
  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "fatou",
      "nom": "sarr",
      "matricule": 2044,
      "moyenne": 18.4,
      "note": 18.75,
    },
    {
      "prenom": "abdou",
      "nom": "diop",
      "matricule": 5600,
      "moyenne": 19.4,
      "note": 19.75,
    },
  ];

  print("_" * 100);
  print("UTILISATION DE FOREACH");

  etudiants.forEach((mapEtudiant) {
    Etudiant temp = Etudiant.fromMap(mapEtudiant);
    print(temp.toString());
  });

  print("|" * 100);

  print("UTILISATEUR DE FOR IN");

  var resultat;

  for (var e in etudiants) {
    resultat = Etudiant.fromMap(e).toString();
  }

  final result = await apiServices.getData(
    "https://jsonplaceholder.typicode.com/users",
  );

  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

  print("|_" * 100);
  for (var e in value) {
    print("${e["name"]} ${e["username"]} ${e["email"]}");
  }

  Enseignant en = Enseignant(
    matiere: "IA",
    prenom: "moustapa",
    nom: "DER",
    matricule: 39000,
  );

  print("|-" * 100);
  print("${en.matricule} ${en.nom} ${en.prenom} ${en.matiere}");
}
