import 'package:flutter/material.dart'; // importe la bibliothèque Material Design de Flutter (widgets, couleurs, thèmes...)

void main() => runApp(MyApp()); // point d'entrée de l'app — lance MyApp comme widget racine

class MyApp extends StatelessWidget { // widget racine de l'application, sans état (pas de données qui changent)
  @override
  Widget build(BuildContext context) { // build() construit l'interface — appelé à chaque rendu
    return MaterialApp( // widget qui configure l'app entière (thème, navigation, titre...)
      title: 'TP2 - Layout', // nom de l'app (affiché dans le gestionnaire de tâches)
      debugShowCheckedModeBanner: false, // cache le bandeau rouge "DEBUG" en haut à droite
      theme: ThemeData(
        primarySwatch: Colors.blue, // couleur principale de l'app (AppBar, boutons...)
        scaffoldBackgroundColor: Colors.grey[100], // couleur de fond de toutes les pages
      ),
      home: PageProfil(), // page affichée au démarrage
    );
  }
}

class PageProfil extends StatelessWidget {
  // la page profil, aussi sans état
  @override
  Widget build(BuildContext context) {
    return Scaffold( // structure de base d'une page : appBar + body + floatingButton...
      appBar: AppBar(
        title: Text('Fiche Profil'), // texte affiché dans la barre du haut
        centerTitle: true, // centre le titre (par défaut il est à gauche sur Android)
      ),
      body: SingleChildScrollView( // rend le contenu scrollable si il dépasse l'écran
        child: Column( // empile les sections verticalement l'une sous l'autre
          children: [
            _buildHeader(), // section 1 : avatar + nom + localisation
            _buildStats(), // section 2 : projets, followers, likes
            _buildBio(), // section 3 : texte de biographie
            _buildCompetences(), // section 4 : tags de compétences
            _buildActions(), // section 5 : boutons contacter + suivre
          ],
        ),
      ),
    ); // ← point-virgule obligatoire pour terminer le return
  }

  // chaque _build...() est une méthode privée (le _ signifie privée en Dart)
  // elles retournent toutes un Widget — c'est le type de retour déclaré

  Widget _buildHeader() {
    return Container(
      width: double.infinity, // prend toute la largeur de l'écran
      padding: EdgeInsets.symmetric(vertical: 32), // espace en haut et bas
      decoration: BoxDecoration(
        gradient: LinearGradient( // dégradé bleu de gauche à droite
          colors: [Colors.blue.shade700, Colors.blue.shade400],
          // bleu foncé → bleu clair
          begin: Alignment.topLeft,
          // départ du dégradé : coin haut-gauche
          end: Alignment.bottomRight, // fin du dégradé : coin bas-droite
        ),
      ),
      child: Column( // empile verticalement : avatar → nom → titre → localisation
        children: [

          // Stack pour superposer le badge vert sur l'avatar
          Stack(
            alignment: Alignment.bottomRight,
            // le badge se positionne en bas à droite
            children: [

              // Couche 1 : avatar blanc (sert de bordure blanche autour de la photo)
              CircleAvatar(
                radius: 56,
                // rayon total avec la bordure blanche
                backgroundColor: Colors.white,
                // cercle blanc visible autour de la photo
                child: CircleAvatar(
                  radius: 52, // légèrement plus petit → crée l'effet bordure
                  backgroundImage: NetworkImage(
                    'https://i.pravatar.cc/150?img=5', // image chargée depuis internet
                  ),
                ),
              ),

              // Couche 2 : badge vert "en ligne" superposé sur l'avatar
              Container(
                width: 22, height: 22, // taille du badge
                decoration: BoxDecoration(
                  color: Colors.green, // couleur verte
                  shape: BoxShape.circle, // forme circulaire
                  border: Border.all( // bordure blanche autour du badge
                    color: Colors.white,
                    width: 3,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 16), // espace entre l'avatar et le nom

          // Nom de l'utilisateur
          Text('Khaoula Saidani',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              )),

          SizedBox(height: 4), // petit espace entre nom et titre

          // Titre professionnel
          Text('Développeuse Flutter & Mobile',
              style: TextStyle(color: Colors.white70, fontSize: 14)),
          // Colors.white70 = blanc à 70% d'opacité → légèrement transparent

          SizedBox(height: 12), // espace avant la localisation

          // Ligne localisation : icône + texte côte à côte
          Row(
            mainAxisSize: MainAxisSize.min,
            // la Row prend seulement la place nécessaire
            children: [
              Icon(Icons.location_on, color: Colors.white70, size: 16),
              SizedBox(width: 4), // petit espace entre icône et texte
              Text('Tunis, Tunisie',
                  style: TextStyle(color: Colors.white70, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }

  // ---- sections suivantes (à compléter) ----


  Widget _buildStats() {
    return Container(
      margin: EdgeInsets.all(16),
      // espace extérieur autour de la carte (séparation avec le header)
      decoration: BoxDecoration(
        color: Colors.white, // fond blanc pour la carte
        borderRadius: BorderRadius.circular(12), // coins arrondis
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            // ombre légère (6% d'opacité)
            blurRadius: 8,
            // flou de l'ombre
            offset: Offset(0, 2), // ombre décalée vers le bas de 2px
          ),
        ],
      ),
      child: Row( // place les 3 stats côte à côte horizontalement
        children: [
          _statItem('42', 'Projets'), // 1er item : occupe 1/3 grâce à Expanded
          _dividerV(), // séparateur vertical entre item 1 et 2
          _statItem('1.2k', 'Followers'), // 2ème item : occupe 1/3
          _dividerV(), // séparateur vertical entre item 2 et 3
          _statItem('348', 'Likes'), // 3ème item : occupe 1/3
        ],
      ),
    );
  }

// méthode réutilisable : un item de statistique
// prend une valeur (ex: '42') et un label (ex: 'Projets')
  Widget _statItem(String valeur, String label) {
    return Expanded( // force l'item à prendre 1/3 de la largeur totale de la Row
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        // espace en haut et bas de chaque item
        child: Column( // empile la valeur et le label verticalement
          children: [
            Text(valeur,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700, // bleu foncé pour la valeur
                )),
            SizedBox(height: 4), // petit espace entre valeur et label
            Text(label,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey, // gris pour le label
                )),
          ],
        ),
      ),
    );
  }

// séparateur vertical : une ligne fine grise entre les stats
  Widget _dividerV() {
    return Container(
      width: 1, // très fin : 1px de large
      height: 50, // hauteur fixe pour ne pas prendre toute la hauteur
      color: Colors.grey.shade200, // gris très clair
    );
  }



  Widget _buildBio() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8), // espace extérieur : 16px gauche/droite, 8px haut/bas
      padding: EdgeInsets.all(20), // espace intérieur : 20px de tous les côtés
      decoration: BoxDecoration(
        color: Colors.white,                    // fond blanc
        borderRadius: BorderRadius.circular(12), // coins arrondis
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06), // ombre très légère
            blurRadius: 8,
            offset: Offset(0, 2), // ombre vers le bas
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // aligne tout à GAUCHE (axe horizontal)
        children: [

          // Titre de section avec accent coloré à gauche
          Row(
            children: [
              Container(
                width: 4, height: 20, // fine barre verticale bleue
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: 8), // espace entre la barre et le texte
              Text('À propos',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  )),
            ],
          ),

          SizedBox(height: 12), // espace entre le titre et le texte

          // Paragraphe de biographie
          Text(
            'Développeuse passionnée par le développement mobile cross-platform. '
                'Spécialisée en Flutter et Dart avec 3 ans d\'expérience. '
                'J\'aime créer des interfaces élégantes et performantes.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700], // gris foncé pour le texte
              height: 1.6, // interligne : 1.6x la taille de la police → plus aéré
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildCompetences() {
    // liste de maps — chaque map contient un label et une couleur
    final List<Map<String, dynamic>> competences = [
      {'label': 'Flutter',    'color': Colors.blue},
      {'label': 'Dart',       'color': Colors.teal},
      {'label': 'Firebase',   'color': Colors.orange},
      {'label': 'REST API',   'color': Colors.purple},
      {'label': 'Git',        'color': Colors.red},
      {'label': 'Android',    'color': Colors.green},
      {'label': 'UI/UX',      'color': Colors.pink},
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // aligne tout à gauche
        children: [

          // titre de section — même style que _buildBio()
          Row(children: [
            Container(
              width: 4, height: 20,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(width: 8),
            Text('Compétences',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ]),

          SizedBox(height: 16),

          // Wrap : comme une Row mais passe à la ligne automatiquement
          // si les éléments dépassent la largeur de l'écran
          Wrap(
            spacing: 8,    // espace horizontal entre chaque tag
            runSpacing: 8, // espace vertical entre chaque ligne de tags
            children: competences.map((c) => _buildTag(
              c['label'] as String, // extrait le label de la map
              c['color'] as Color,  // extrait la couleur de la map
            )).toList(), // .map() retourne un Iterable → .toList() le convertit en List<Widget>
          ),
        ],
      ),
    );
  }

// widget réutilisable : un tag coloré
  Widget _buildTag(String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),  // fond très légèrement coloré (12% opacité)
        borderRadius: BorderRadius.circular(20), // coins très arrondis → forme pilule
        border: Border.all(
          color: color.withOpacity(0.4), // bordure de la même couleur mais plus visible (40%)
        ),
      ),
      child: Text(label,
          style: TextStyle(
            color: color,              // texte de la même couleur que le tag
            fontSize: 13,
            fontWeight: FontWeight.w600, // semi-bold
          )),
    );
  }



  Widget _buildActions() {
    return Padding(
      padding: EdgeInsets.all(16), // espace extérieur autour des boutons
      child: Row( // place les deux boutons côte à côte horizontalement
        children: [

          // Bouton principal "Contacter" — prend 2/3 de la largeur
          Expanded(
            flex: 2, // flex: 2 = 2 parts sur 3 au total → 2/3 de la largeur
            child: ElevatedButton.icon(
              onPressed: () {}, // action au clic (vide pour l'instant)
              icon: Icon(Icons.message), // icône à gauche du texte
              label: Text('Contacter'),  // texte du bouton
              style: ElevatedButton.styleFrom(
                minimumSize: Size(0, 48), // hauteur minimale de 48px (0 = largeur gérée par Expanded)
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // coins arrondis
                ),
              ),
            ),
          ),

          SizedBox(width: 12), // espace entre les deux boutons

          // Bouton secondaire "Suivre" — prend 1/3 de la largeur
          Expanded(
            flex: 1, // flex: 1 = 1 part sur 3 au total → 1/3 de la largeur
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.person_add),
              label: Text('Suivre'),
              style: OutlinedButton.styleFrom(
                minimumSize: Size(0, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

} // ← accolade qui ferme PageProfil — tout doit être AVANT celle-ci