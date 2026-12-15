# Système de recrutement et de paie — première tranche

## Candidats de départ

### Lina Torres
- 22 ans
- Designer junior
- Salaire proposé : 4 000 $ / mois
- Vitesse : 4/5
- Qualité : 2/5
- Expérience : 1/5
- Présentation : « Jeune diplômée. J’ai des idées plein mes carnets. »
- Profil de gameplay : créativité et énergie ; accompagnement nécessaire.

### Owen Brooks
- 29 ans
- Designer confirmé
- Salaire proposé : 7 000 $ / mois
- Vitesse : 3/5
- Qualité : 4/5
- Expérience : 3/5
- Présentation : « 4 ans en applications mobiles. Simple à utiliser, sinon rien. »
- Profil de gameplay : conception UX et cohérence produit ; rémunération plus élevée.

Ces salaires et statistiques sont des valeurs de gameplay.

## Recrutement
- Un candidat recruté est enregistré dans la sauvegarde locale.
- Un même candidat ne peut pas être recruté deux fois.
- L'effectif et la masse salariale sont recalculés à partir des contrats présents dans la sauvegarde.
- Le recrutement ne débite pas immédiatement la trésorerie : le salaire est payé à la clôture de la période mensuelle.
- Une embauche dont la sauvegarde échoue est annulée en mémoire.

## Cycle mensuel et paie
- La campagne commence en avril 2026.
- Le joueur déclenche manuellement la clôture depuis l'écran de gestion financière accessible après le chapitre 01.
- Un écran de confirmation affiche la période, la masse salariale, la trésorerie avant/après paiement et le runway estimé.
- La confirmation débite une fois la masse salariale du mois, enregistre le paiement et avance la période d'un mois.
- La période, la trésorerie et le dernier paiement sont sauvegardés.
- Si l'écriture de sauvegarde échoue, la clôture est annulée et les valeurs précédentes sont restaurées.
- Si la trésorerie devient négative, le déficit est conservé et signalé comme une situation financière critique ; aucune faillite automatique n'est déclenchée à ce stade.

## Calculs
- Masse salariale mensuelle : somme des salaires positifs des employés uniques recrutés.
- Runway estimé : trésorerie actuelle divisée par les dépenses mensuelles connues.
- Si aucune charge mensuelle n'est connue, le runway est affiché comme non calculable (la valeur numérique interne reste à zéro).
- À ce stade, les salaires sont les seules dépenses récurrentes simulées. Les loyers, outils, impôts, revenus et autres flux seront ajoutés dans les systèmes économiques ultérieurs.

## Limites restantes
- Contrats avec date d'entrée en poste et négociation salariale.
- Affectation de tâches, charge de travail, moral et progression des compétences.
- Revenus clients, dépenses hors salaires, taxes, investissements et financement.
- Historique comptable complet et états financiers.
- Tests de clôture et de sauvegarde sur appareils Android/iOS.
