abstract class personne{
  final String nom;
  final String prenom;
  final int matricule;

  personne({required this.nom,required this.prenom,required this.matricule,});

  String getPrenom();
  String getNom();
  }
