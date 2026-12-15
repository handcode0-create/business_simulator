# Acte I — The Spark / Chapitre 01 — The Idea

## Portée du prototype

Cette première tranche jouable implémente la boucle narrative fondatrice sur mobile :

1. Introduction au garage à 23 h 47.
2. Choix d'une ambition parmi trois trajectoires viables.
3. Choix d'une priorité secondaire propre à l'ambition.
4. Négociation de l'engagement d'Elias Morel.
5. Réaction à l'annonce de Finexa.
6. Événement final et déblocage narratif du chapitre 02.

## Branches stratégiques

- **Financial Ecosystem** : plateforme financière intégrée ; priorités possibles : fonctions essentielles, architecture complète ou partenaire technologique.
- **Billing Revolution** : facturation ; cibles possibles : indépendants, petites entreprises, agences et prestataires.
- **Intelligence Engine** : intelligence financière ; priorités possibles : prévisions de trésorerie, analyse des dépenses ou détection des risques.

Aucune branche n'est déclarée gagnante. Les choix enregistrés orienteront les systèmes et événements futurs.

## Variables persistantes

Les données de campagne sont stockées localement dans `user://novamind_campaign.cfg` via `ConfigFile`.

- `ambition_initiale`
- `orientation_produit`
- `cible_commerciale`
- `relation_elias`
- `confiance_elias`
- `engagement_elias`
- `accord_fondateur_elias`
- `participation_capital_elias`
- `strategie_initiale`
- `attitude_face_finexa`
- `reputational_profile`

Les indicateurs de validation du chapitre sont sauvegardés séparément afin d'éviter de débloquer la suite sans avoir effectué les étapes requises.

## Limites actuelles

- Le décor isométrique dessiné par code est un placeholder de mise en place ; il sera remplacé par les illustrations de production.
- Les personnages finaux, portraits, sprites, animations et assets de décor ne sont pas encore intégrés.
- Les conséquences de négociation sont persistantes, mais l'acceptation d'Elias et les effets économiques avancés restent à enrichir.
- Le HUD affiche la trésorerie et l'effectif ; dépenses mensuelles et runway sont présents dans l'état de campagne, mais ne sont pas encore alimentés par une économie complète.
- Le recrutement, l'affectation des tâches, la simulation du concurrent, les clients, les investisseurs, le conseil d'administration et les levées de fonds sont des systèmes à développer dans les prochaines tranches.

## Critères d'acceptation de cette tranche

- L'application démarre sur la scène principale.
- Le joueur peut traverser les étapes du chapitre sans clavier.
- Chaque décision modifie l'état de campagne.
- Les données survivent à la fermeture et au redémarrage de l'application.
- Le chapitre ne se termine que lorsque toutes les étapes obligatoires sont validées.
