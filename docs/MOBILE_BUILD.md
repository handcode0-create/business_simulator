# Préparation des builds Android et iOS

Le projet utilise Godot 4 et une fenêtre de conception portrait 720 × 1280 avec mise à l'échelle des éléments d'interface.

## Android

Sur une machine de build :

1. Installer une version stable de Godot 4.x.
2. Installer les modèles d'export correspondant exactement à cette version de Godot.
3. Installer et configurer le JDK et l'Android SDK requis par la documentation de cette version.
4. Dans Godot, ouvrir **Project > Export**, ajouter un preset Android et configurer le package ID, l'orientation portrait et les architectures prises en charge.
5. Générer un APK de test, puis un AAB signé pour Google Play.

Ne jamais commiter les keystores, mots de passe ou fichiers de signature.

## iOS

La génération et la signature d'une application iOS nécessitent macOS et Xcode :

1. Installer Godot 4.x et les modèles d'export correspondants.
2. Ajouter un preset iOS dans **Project > Export**.
3. Configurer le Bundle Identifier, l'équipe de signature et les paramètres d'export.
4. Exporter le projet Xcode.
5. Ouvrir le projet dans Xcode, configurer la signature puis tester sur simulateur et appareil.

Un Mac avec Xcode est nécessaire pour produire et signer le build iOS final. Un PC Windows seul ne peut pas effectuer cette étape de signature iOS.

## Vérifications avant publication

- Tester plusieurs ratios d'écran et zones de sécurité.
- Vérifier les interactions tactiles et la taille des cibles.
- Tester la reprise après suspension et la sauvegarde locale.
- Tester les performances sur appareils Android modestes et iPhone pris en charge.
- Ajouter les icônes, écrans de lancement, politiques de confidentialité et fiches stores avant publication.
