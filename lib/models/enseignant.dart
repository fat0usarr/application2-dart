import 'package:app1/models/personne.dart';

class Enseignant extends personne{

  final String matiere;

  var prenom;

  Enseignant({
    required super.prenom,
    required super.nom,
    required super.matricule,
    required this.matiere 
  }) {
    // TODO: implement Enseignant
    throw UnimplementedError();
  }

  get nom => null;

  get matricule => null;

  @override
  String getNom() {
    // TODO: implement getNom
    return this.nom; 
  }

  @override
 String getPrenom(){
  //TODO: implement getPrenom
  return this.prenom;
 }


}

