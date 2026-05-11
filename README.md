# TP2 Flutter - Layout Fiche Profil 👤

Une application Flutter réalisée dans le cadre du TP2, démontrant la création de layouts avancés à travers une page de profil utilisateur complète.

---

## 📱 Aperçu

L'application affiche une fiche profil moderne avec plusieurs sections :
- En-tête avec avatar, nom et localisation
- Statistiques (Projets, Followers, Likes)
- Biographie
- Compétences sous forme de tags colorés
- Boutons d'action (Contacter & Suivre)

---

## 🛠️ Technologies utilisées

- [Flutter](https://flutter.dev/) - Framework UI
- [Dart](https://dart.dev/) - Langage de programmation
- Material Design 3

---

## 📸 Structure du projet

```
lib/
└── main.dart
    ├── MyApp            # Widget racine
    └── PageProfil       # Page principale
        ├── _buildHeader()      # Avatar + nom + localisation
        ├── _buildStats()       # Projets / Followers / Likes
        ├── _buildBio()         # Biographie
        ├── _buildCompetences() # Tags de compétences
        └── _buildActions()     # Boutons Contacter & Suivre
```

---

## 🧩 Concepts Flutter abordés

- `Column`, `Row`, `Stack` — mise en page
- `Expanded` et `flex` — répartition de l'espace
- `Wrap` — retour à la ligne automatique
- `LinearGradient` — dégradé de couleurs
- `BoxDecoration` — coins arrondis, ombres, bordures
- `NetworkImage` — chargement d'image depuis internet
- `SingleChildScrollView` — contenu scrollable
- Widgets réutilisables avec méthodes `_build...()`

---

## 🚀 Lancer le projet

### Prérequis

- Flutter SDK installé → [Installer Flutter](https://docs.flutter.dev/get-started/install)
- Android Studio ou VS Code
- Un émulateur Android ou un appareil physique

### Commandes

```bash
git clone https://github.com/your-username/tp2_flutter_layout_profil.git
cd tp2_flutter_layout_profil
flutter pub get
flutter run
```

---

## 👤 Profil affiché

| Champ        | Valeur                          |
|--------------|---------------------------------|
| Nom          | Khaoula Saidani                 |
| Titre        | Développeuse Flutter & Mobile   |
| Localisation | Tunis, Tunisie                  |
| Projets      | 42                              |
| Followers    | 1.2k                            |
| Likes        | 348                             |

---

## 👩‍💻 Auteur

Réalisé dans le cadre des travaux pratiques Flutter — TP2 Layout.
