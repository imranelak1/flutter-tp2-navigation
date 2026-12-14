# TP2 · Navigation entre deux écrans

Sélection propose trois produits électroniques avec leurs prix en dirhams. Touchez une référence pour consulter sa fiche, puis utilisez **Retour** ou la flèche de la barre supérieure.

<p>
<img src="docs/catalogue.png" width="260" alt="Catalogue des trois références">
<img src="docs/fiche.png" width="260" alt="Fiche du portable HP">
</p>

## Exécution

Le projet Flutter s’appelle `catalogue_app`. Utiliser Flutter 3.50 avec Dart 3.14 ou une version compatible. Une cible Android, iOS ou Chrome suffit.

```sh
flutter pub get
flutter run -d chrome
```

Pour un émulateur, lancer celui-ci, repérer son identifiant avec `flutter devices`, puis lancer `flutter run -d <identifiant>`.

## Navigation

1. `lib/product.dart` définit les données de chaque produit.
2. `lib/home_page.dart` construit une liste. Un appui ajoute une `MaterialPageRoute` à la pile avec `Navigator.push`.
3. `lib/details_page.dart` reçoit le produit par son constructeur et lit son nom, sa description et son prix. `Navigator.pop` retire la fiche et révèle le catalogue, qui conserve sa position de défilement.

## Vérification

```sh
flutter analyze
flutter test
```

Le test parcourt les trois références et vérifie l’identité du produit transmis, sa description, son prix et le retour à la liste. Les captures sont générées avec le moteur de test de Flutter via `flutter test --update-goldens test/captures.dart`.

## Références

Énoncé « TP2 Navigation » du cours FlutterG2, [documentation de Navigator](https://api.flutter.dev/flutter/widgets/Navigator-class.html) et icônes Material. Assistance de Codex (OpenAI) pour le code, les tests et la documentation.
