class Etudiant {
  // late String prenom;
  // late String nom;
  // late int matricule;
  // late double _moyenne; //prvate : _

  // final String prenom;
  // final String nom;
  // final int matricule;
  // double _moyenne=0;

  String prenom;
  String nom;
  int matricule;
  double _moyenne = 0;
  double note;

// Constructeur argument positionnel
  // Etudiant(this.prenom, this.nom, this.matricule, this._moyenne );

  // constructor argument nommé
  Etudiant({
    required this.prenom,
     required this.nom, 
     required this.matricule, 
     required this.note,
     });
     
  double get moyenne{
    return _moyenne;
  }

  set moyenne(double x){
    if(x >= 0 && x <= 20){
      _moyenne = x;
    }else{
      print("la moyenne doit etre entre 0 et 20");
    }
  }

  @override
  String toString() {
    // TODO: implement toString
    return "matricule : $matricule $prenom, $nom a $_moyenne de moyenne";
  }

  static Etudiant fromMap(Map<String, dynamic> et) {
    Etudiant e = Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"],
    );

    if (et["moyenne"] != null) {
      e.moyenne = (et["moyenne"] as num).toDouble();
    }

    return e;
  }
}