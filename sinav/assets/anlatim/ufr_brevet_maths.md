:::bilgi Ce que vous allez apprendre
- Comment est construite l'épreuve de mathématiques du diplôme national du brevet (DNB)
- Les automatismes de calcul : fractions, puissances, notation scientifique, priorités
- Le calcul littéral : développer, factoriser, résoudre une équation, tester une égalité
- La proportionnalité, les pourcentages et les évolutions successives
- Les fonctions linéaires et affines, image et antécédent
- Statistiques et probabilités
- La géométrie du cycle 4 : Pythagore, Thalès, trigonométrie, transformations, aires et volumes
- Les programmes de calcul et les scripts Scratch
:::

## 1. L'épreuve de mathématiques du brevet

Depuis la session 2026, la moyenne du brevet combine le contrôle continu de la classe de troisième (40 %) et les épreuves finales (60 %) ; le diplôme est attribué à partir de 10 sur 20. L'épreuve écrite de mathématiques dure **2 heures** et a un **coefficient 2**. Elle se compose de deux parties :
- **Partie 1 — automatismes** : environ 20 minutes, **sans calculatrice**, 6 points. Des questions courtes vérifient des savoir-faire rapides (calcul, conversion, lecture de graphique, pourcentage).
- **Partie 2 — raisonnement et résolution de problèmes** : environ 1 h 40, **avec calculatrice**, 14 points. Les exercices sont plus longs ; la qualité de la rédaction est évaluée.

Les sujets portent sur le programme du cycle 4 (5e, 4e, 3e). Les modalités peuvent évoluer d'une session à l'autre : consultez la note de service de votre session sur le site du ministère.

Dans l'application, les questions sont à cinq propositions : elles entraînent les automatismes et les étapes de raisonnement. Sur la copie, il faudra rédiger : écrire la propriété utilisée, le calcul, puis la conclusion avec l'unité.

Conseil pour l'examen : dans la partie sans calculatrice, vérifiez chaque résultat par un ordre de grandeur ; dans la partie avec calculatrice, citez toujours le théorème avant de calculer.

## 2. Nombres et calculs

### Fractions

- Additionner ou soustraire : réduire au **même dénominateur**. 3/4 + 5/6 = 9/12 + 10/12 = 19/12.
- Multiplier : numérateurs entre eux, dénominateurs entre eux. 2/3 × 9/4 = 18/12 = 3/2.
- Diviser : multiplier par l'**inverse**. 5/6 ÷ 10/3 = 5/6 × 3/10 = 15/60 = 1/4.
- Simplifier : diviser numérateur et dénominateur par un diviseur commun.

### Puissances et notation scientifique

10^a × 10^b = 10^(a+b) ; 10^a ÷ 10^b = 10^(a−b) ; (10^a)^b = 10^(a×b) ; 10^0 = 1 ; 10^(−n) = 1/10^n.

La **notation scientifique** s'écrit a × 10^n avec **1 ≤ a < 10**. Exemples : 45 000 = 4,5 × 10^4 ; 0,00045 = 4,5 × 10^(−4).

### Arithmétique

Un nombre **premier** a exactement deux diviseurs : 1 et lui-même (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31…). Tout entier supérieur à 1 se décompose en produit de facteurs premiers : 84 = 2² × 3 × 7. Cette décomposition permet de trouver un plus grand diviseur commun (problèmes de partage en lots identiques) ou de simplifier une fraction.

:::ornek Exemple 1 — automatisme sur les fractions
Sans calculatrice, calculer 2/5 − 1/3 × 3/4.
A) 3/20
B) 1/20
C) 1/4
D) 13/20
E) 7/20
---
Priorité à la multiplication : 1/3 × 3/4 = 3/12 = 1/4. Puis 2/5 − 1/4 = 8/20 − 5/20 = 3/20. Réponse **A**. L'erreur classique consiste à soustraire d'abord (2/5 − 1/3 = 1/15, puis × 3/4 = 3/60 = 1/20), ce qui ne respecte pas les priorités. 13/20 additionne au lieu de soustraire.
:::

:::ornek Exemple 2 — arithmétique
Un pâtissier a 126 macarons au chocolat et 90 à la vanille. Il veut faire le plus grand nombre de boîtes identiques, en utilisant tous les macarons. Combien de boîtes ?
A) 6
B) 9
C) 18
D) 36
E) 630
---
126 = 2 × 3² × 7 et 90 = 2 × 3² × 5. Le plus grand diviseur commun est 2 × 3² = 18. Réponse **C** : 18 boîtes de 7 macarons au chocolat et 5 à la vanille. 6 et 9 sont des diviseurs communs, mais pas les plus grands ; 630 est le plus petit multiple commun.
:::

## 3. Calcul littéral et équations

### Développer et factoriser

- Distributivité simple : k(a + b) = ka + kb.
- Double distributivité : (a + b)(c + d) = ac + ad + bc + bd.
- Identités remarquables : (a + b)^2 = a^2 + 2ab + b^2 ; (a − b)^2 = a^2 − 2ab + b^2 ; (a − b)(a + b) = a^2 − b^2.

Factoriser, c'est faire l'inverse : repérer un facteur commun, ou reconnaître une identité. Exemple : 3x^2 − 12x = 3x(x − 4) ; x^2 − 49 = (x − 7)(x + 7).

### Résoudre une équation

Pour ax + b = cx + d, on regroupe les termes en x d'un côté, les nombres de l'autre, puis on divise. Une **équation produit nul** se résout avec la propriété : A × B = 0 si et seulement si A = 0 ou B = 0.

### Prouver ou réfuter

Pour prouver qu'un programme de calcul donne toujours le même type de résultat, on utilise une **lettre** ; un exemple ne suffit pas. Pour montrer qu'une affirmation est fausse, **un contre-exemple** suffit.

:::ornek Exemple 3 — mise en équation
Le périmètre d'un rectangle est 46 cm et sa longueur mesure 5 cm de plus que sa largeur. Quelle est sa largeur ?
A) 9 cm
B) 20,5 cm
C) 14 cm
D) 18 cm
E) 23 cm
---
Notons x la largeur ; la longueur vaut x + 5. Périmètre : 2(x + x + 5) = 46, soit 4x + 10 = 46, donc 4x = 36 et x = 9 cm. Réponse **A**. Vérification : longueur 14 cm, 2 × (9 + 14) = 46. 14 cm est la longueur ; 23 cm est le demi-périmètre.
:::

:::ornek Exemple 4 — programme de calcul et preuve
Programme : choisir un nombre ; le multiplier par 4 ; ajouter 8 ; diviser par 4 ; soustraire le nombre de départ. Quel est le résultat ?
A) Le nombre de départ
B) Toujours 2
C) Toujours 8
D) Le double du nombre de départ
E) Toujours 0
---
Avec x : (4x + 8) ÷ 4 − x = x + 2 − x = 2. Réponse **B**. Le calcul littéral prouve que le résultat vaut 2 pour tout nombre. Test avec 5 : (20 + 8) ÷ 4 − 5 = 7 − 5 = 2.
:::

:::dikkat Erreur fréquente : le carré d'un nombre négatif
(−3)^2 = 9, mais −3^2 = −9 : sans parenthèses, le carré ne porte que sur 3. Quand vous remplacez x par un nombre négatif, écrivez **toujours** des parenthèses : pour x = −2, 2x^2 = 2 × (−2)^2 = 8.
:::

## 4. Proportionnalité et pourcentages

Deux grandeurs sont **proportionnelles** si l'on passe de l'une à l'autre en multipliant par un même nombre (le coefficient de proportionnalité). Dans un tableau, on utilise le **produit en croix** ; sur un graphique, la représentation est une droite passant par l'origine.

| Opération | Coefficient multiplicateur |
|---|---|
| Augmenter de t % | 1 + t/100 |
| Diminuer de t % | 1 − t/100 |
| Hausse de 20 % | 1,20 |
| Baisse de 15 % | 0,85 |
| +20 % puis −20 % | 1,20 × 0,80 = 0,96 (baisse de 4 %) |

On calcule aussi des **vitesses** (v = d ÷ t ; attention, 1 h 30 = 1,5 h), des **échelles** (distance sur la carte ÷ distance réelle, dans la même unité) et des **ratios** (partager 360 selon 2 : 3 : 4 : 9 parts de 40, soit 80, 120 et 160).

:::ornek Exemple 5 — évolution réciproque
Après une hausse de 25 %, un vélo coûte 300 €. Quel était son prix avant la hausse ?
A) 225 €
B) 240 €
C) 275 €
D) 375 €
E) 250 €
---
Le prix initial P vérifie P × 1,25 = 300, donc P = 300 ÷ 1,25 = 240 €. Réponse **B**. Retirer 25 % de 300 (A, 225 €) est l'erreur classique : le pourcentage s'applique au prix initial, pas au prix final. Vérification : 240 × 1,25 = 300.
:::

## 5. Fonctions

Une **fonction linéaire** s'écrit f(x) = ax : sa représentation est une droite passant par l'origine, elle traduit une situation de proportionnalité. Une **fonction affine** s'écrit f(x) = ax + b : droite d'ordonnée à l'origine b et de coefficient directeur a.

- **Image** de 2 par f : le nombre f(2), obtenu en remplaçant x par 2.
- **Antécédent** de 5 par f : un nombre x tel que f(x) = 5, obtenu en résolvant une équation.
- Sur un graphique, l'image se lit sur l'axe des ordonnées, l'antécédent sur l'axe des abscisses.
- Le coefficient a se calcule à partir de deux points : a = (f(x2) − f(x1)) ÷ (x2 − x1).

:::ornek Exemple 6 — fonction affine
Une salle de sport propose un abonnement de 15 € par mois plus 3 € par séance. On note f(x) le coût mensuel pour x séances. Combien de séances peut-on faire avec 51 € ?
A) 17
B) 15
C) 10
D) 12
E) 22
---
f(x) = 3x + 15. On résout 3x + 15 = 51 : 3x = 36, donc x = 12 séances. Réponse **D**. 17 vient de 51 ÷ 3 sans retirer l'abonnement. On cherche ici un antécédent de 51.
:::

## 6. Statistiques et probabilités

- **Moyenne** : somme des valeurs ÷ effectif total ; **moyenne pondérée** : somme des (valeur × coefficient) ÷ somme des coefficients.
- **Médiane** : on range la série ; pour un effectif impair, c'est la valeur centrale ; pour un effectif pair, la moyenne des deux valeurs centrales.
- **Étendue** : plus grande valeur − plus petite valeur.
- **Probabilité** dans une situation d'équiprobabilité : nombre d'issues favorables ÷ nombre d'issues possibles. Elle est toujours comprise entre 0 et 1 ; la probabilité de l'événement contraire vaut 1 − p.
- Pour deux épreuves successives, on utilise un **arbre** ou un tableau à double entrée.

:::ornek Exemple 7 — probabilité avec deux dés
On lance deux dés équilibrés à six faces et on additionne les résultats. Quelle est la probabilité d'obtenir 7 ?
A) 1/12
B) 1/11
C) 7/36
D) 1/6
E) 1/2
---
Il y a 6 × 6 = 36 issues équiprobables. Les couples donnant 7 sont (1;6), (2;5), (3;4), (4;3), (5;2), (6;1) : 6 issues. Probabilité = 6/36 = 1/6. Réponse **D**. 1/11 vient de l'erreur qui considère les 11 sommes possibles (de 2 à 12) comme équiprobables, ce qui est faux.
:::

## 7. Géométrie

### Pythagore et sa réciproque

Si ABC est rectangle en A, alors BC^2 = AB^2 + AC^2. Réciproquement, si le carré du plus grand côté est égal à la somme des carrés des deux autres, le triangle est rectangle. Si l'égalité n'est pas vérifiée, le triangle n'est pas rectangle (contraposée).

### Thalès

Si M est sur (AB), N sur (AC) et (MN) // (BC), alors AM/AB = AN/AC = MN/BC. La réciproque permet de démontrer que deux droites sont parallèles si les rapports sont égaux et les points dans le même ordre.

### Trigonométrie

Dans un triangle rectangle, pour un angle aigu : cos = adjacent ÷ hypoténuse, sin = opposé ÷ hypoténuse, tan = opposé ÷ adjacent (moyen mnémotechnique CAH-SOH-TOA). Pour trouver un angle, on utilise les touches arccos, arcsin ou arctan de la calculatrice.

### Transformations

Symétrie axiale, symétrie centrale, translation, rotation conservent les longueurs, les angles et les aires. Une **homothétie** de rapport k (ou un agrandissement-réduction) multiplie les longueurs par |k|, les aires par k^2, les volumes par k^3.

:::ornek Exemple 8 — trigonométrie
Une échelle de 5 m est posée contre un mur vertical ; son pied est à 1,5 m du mur. Quel angle, arrondi au degré, l'échelle fait-elle avec le sol ? (cos 73° ≈ 0,29 ; cos 17° ≈ 0,96)
A) 17°
B) 30°
C) 73°
D) 60°
E) 90°
---
Le triangle formé par le mur, le sol et l'échelle est rectangle au pied du mur. Pour l'angle au sol, le côté adjacent est la distance au mur (1,5 m) et l'hypoténuse l'échelle (5 m) : cos = 1,5 ÷ 5 = 0,3, ce qui donne environ 73°. Réponse **C**. 17° est l'angle entre l'échelle et le mur.
:::

:::ornek Exemple 9 — Thalès
Sur la figure, les points A, M, B sont alignés, ainsi que A, N, C, et (MN) // (BC). AM = 4 cm, MB = 2 cm, MN = 5 cm. Combien mesure BC ?
A) 2,5 cm
B) 7,5 cm
C) 10 cm
D) 3,3 cm
E) 6 cm
---
Attention : AB = AM + MB = 6 cm. Thalès : AM/AB = MN/BC, soit 4/6 = 5/BC, donc BC = 5 × 6 ÷ 4 = 7,5 cm. Réponse **B**. Utiliser MB au lieu de AB (4/2 = 5/BC) donne 2,5 cm : c'est le piège le plus fréquent.
:::

:::dikkat Attention : rédiger un théorème
Sur la copie, on cite les hypothèses avant d'appliquer un théorème : « Le triangle ABC est rectangle en A, donc d'après le théorème de Pythagore… », « Les droites (MN) et (BC) sont parallèles, donc d'après le théorème de Thalès… ». Sans hypothèse, le calcul n'est pas justifié et des points sont perdus.
:::

## 8. Grandeurs, mesures et algorithmique

| Figure ou solide | Formule |
|---|---|
| Disque | Aire = π r^2 ; périmètre = 2π r |
| Triangle | Aire = base × hauteur ÷ 2 |
| Pavé droit | V = L × l × h |
| Prisme droit, cylindre | V = aire de la base × hauteur |
| Pyramide, cône | V = aire de la base × hauteur ÷ 3 |
| Boule | V = 4/3 π r^3 |

Conversions : 1 m³ = 1 000 dm³ = 1 000 L ; 1 dm³ = 1 L ; 1 cm³ = 1 mL ; 1 m² = 100 dm² ; 1 h = 60 min.

**Scratch** : on exécute le script pas à pas en notant la valeur des variables à chaque étape. Les blocs « répéter n fois » et « si … alors … sinon » sont les plus fréquents ; une boucle « répéter 4 fois : avancer de 50, tourner de 90° » trace un carré de côté 50.

:::ornek Exemple 10 — script
Un script fixe x à 4, puis répète 3 fois : « ajouter 5 à x ». Enfin, il affiche 2 × x. Quel nombre s'affiche ?
A) 19
B) 38
C) 23
D) 30
E) 18
---
Après la boucle : x = 4 + 5 + 5 + 5 = 19. Le script affiche 2 × 19 = 38. Réponse **B**. 19 oublie la dernière multiplication ; 23 (2 × 4 + 5 × 3) double trop tôt ; 30 et 18 viennent d'un mauvais comptage des tours de boucle. Suivez l'ordre exact des blocs.
:::

## 9. Tableau récapitulatif

| Domaine | À savoir par cœur |
|---|---|
| Fractions | Même dénominateur pour + et − ; inverse pour ÷ |
| Puissances | Exposants qui s'additionnent ; 1 ≤ a < 10 |
| Calcul littéral | Trois identités remarquables ; produit nul |
| Pourcentages | Coefficients multiplicateurs qui se multiplient |
| Fonctions | Image = f(x) ; antécédent = solution de f(x) = y |
| Statistiques | Médiane sur série rangée ; moyenne pondérée |
| Probabilités | Favorables ÷ possibles ; arbre pour deux épreuves |
| Géométrie | Pythagore, Thalès, CAH-SOH-TOA |
| Agrandissement | Longueurs × k, aires × k^2, volumes × k^3 |

:::akilda À retenir
- Toujours vérifier un résultat par un ordre de grandeur ou en remplaçant dans l'équation.
- Les pourcentages successifs se multiplient.
- Une image se calcule, un antécédent se cherche en résolvant une équation.
- Une probabilité est comprise entre 0 et 1.
- Citer les hypothèses avant Pythagore, Thalès ou la trigonométrie.
- Un exemple ne prouve pas une propriété générale ; un contre-exemple suffit à la réfuter.
:::

## 10. Types de questions et stratégies

**Automatismes (sans calculatrice).** Questions rapides de calcul, de conversion, de pourcentage, de lecture graphique. Stratégie : poser le calcul sur le brouillon, vérifier par estimation, ne pas rester bloqué.

**Problème concret.** Un texte (facture, trajet, recette, plan) cache souvent une proportionnalité, une équation ou une formule de volume. Stratégie : surligner les données, nommer l'inconnue, écrire l'équation, conclure par une phrase avec l'unité.

**Géométrie.** Faites un schéma codé. Repérez l'angle droit (Pythagore, trigonométrie) ou les parallèles (Thalès). Vérifiez la cohérence : l'hypoténuse est le plus grand côté ; un côté obtenu par Thalès dans un triangle « intérieur » est plus petit.

**Statistiques et probabilités.** Rangez la série avant de chercher la médiane ; comptez les issues avec un arbre ou un tableau.

**Vrai ou faux justifié.** Pour « faux », un contre-exemple ; pour « vrai », une preuve générale (calcul littéral, propriété).

**Algorithmique.** Tableau de suivi des variables, étape par étape.

:::dayanak Sources et références
- Ministère de l'Éducation nationale : page « Le diplôme national du brevet » et Bulletin officiel (note de service sur les modalités de la session 2027)
- Éduscol : « Les épreuves du DNB » (structure de l'épreuve de mathématiques)
- Programme de mathématiques du cycle 4
- Tous les exercices de ce cours sont originaux et ont été résolus pas à pas.
:::
