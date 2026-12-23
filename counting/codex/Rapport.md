# Erdős 394 — contre-expertise indépendante et extension à 33!

**Verdict.** Les deux fractions demandées sont exactes pour la définition fournie. En poussant le même critère jusqu’à 33, je trouve une densité inférieure des échecs strictement supérieure à **46,9796 %**. À ce niveau, les deux algorithmes donnent 4 079 395 361 740 827 738 190 602 602 159 308 800 classes modulo 33!. Ce résultat est une borne démontrée avec calcul, sous réserve d’une erreur de programme ou de raisonnement. La question de l’infinité des succès reste entière.

Les deux méthodes concordent pour M de 3 à 24 ainsi que pour 32 et 33. Pour les valeurs intermédiaires de 25 à 31, le tableau reprend la méthode des préfixes. Les pourcentages sont tronqués vers le bas.

| M | Fraction réduite | Pourcentage tronqué |
|---:|---:|---:|
| 3 | 0 | 0,00000000 % |
| 4 | 1/24 | 4,16666666 % |
| 5 | 11/120 | 9,16666666 % |
| 6 | 29/240 | 12,08333333 % |
| 7 | 277/1680 | 16,48809523 % |
| 8 | 103/560 | 18,39285714 % |
| 9 | 38011/181440 | 20,94962522 % |
| 10 | 193337/907200 | 21,31139770 % |
| 11 | 321611/1247400 | 25,78250761 % |
| 12 | 5224243/19958400 | 26,17566037 % |
| 13 | 14333327/51891840 | 27,62154319 % |
| 14 | 87422977/302702400 | 28,88083378 % |
| 15 | 545873297/1816214400 | 30,05555384 % |
| 16 | 489404087/1614412800 | 30,31468079 % |
| 17 | 83605782119/247005158400 | 33,84778790 % |
| 18 | 2558166840683/7410154752000 | 34,52244826 % |
| 19 | 32828341485739/84475764172800 | 38,86125423 % |
| 20 | 376552541191/959951865600 | 39,22618984 % |
| 21 | 58410052127489/147832587302400 | 39,51094490 % |
| 22 | 1635406326793171/4065396150816000 | 40,22747762 % |
| 23 | 18523949087734823/44001934808832000 | 42,09803311 % |
| 24 | 425166733227184747/997377189000192000 | 42,62847976 % |
| 25 | 494900871419883451/1150819833461760000 | 43,00420074 % |
| 26 | 1765735551239449579/4051844830313280000 | 43,57855804 % |
| 27 | 23042453649091391863/52511909000860108800 | 43,88043414 % |
| 28 | 1163697570217520277629/2625595450043005440000 | 44,32128225 % |
| 29 | 6854123891201793309353/15228453610249431552000 | 45,00866645 % |
| 30 | 85804636926059152444429/190355670128117894400000 | 45,07595537 % |
| 31 | 70179072610409740317229/153273396726536486400000 | 45,78685806 % |
| 32 | 6191188477285374403661047/13488058911935210803200000 | 45,90125619 % |
| 33 | 975843751947390527159700263/2077161072438022463692800000 | 46,97968611 % |

## Définition et réduction

Pour n ≥ 3, noter tₖ le premier départ strictement positif d’un produit de k entiers consécutifs divisible par n!. Un échec est l’existence de 2 ≤ k < n avec tₖ ≥ tₖ₋₁ − 1. Chaque tₖ existe (prendre n!). Les produits finissant avant n sont au plus (n−1)! et ne conviennent jamais. Posons j = n−k et écrivons n+h pour le dernier entier. Le départ est h+j+1. Par simplification de (n+h)! / (h+j)! on obtient

    B₀ = 1,   Bₕ = (n+1)…(n+h),
    Hⱼ = min { h ≥ 0 | (h+j)! divise Bₕ },
    tₙ₋ⱼ = 1+j+Hⱼ.

À h fixé, les j admissibles forment un segment initial. Hⱼ est donc croissant au sens large. Par substitution, l’échec équivaut exactement à Hⱼ = Hⱼ₊₁ pour au moins un 1 ≤ j ≤ n−2. En particulier H₁ = 0. Une première exploration commençant à h = 1 donnait une valeur trop haute. Elle a été écartée, les deux calculs fournis incluent le départ correspondant à h = 0.

### Critère fini

Fixons 3 ≤ M ≤ n. Pour 0 ≤ h ≤ M−2, soit Cₕ le plus grand l ≤ M tel que l! divise Bₕ. Posons Aₕ = Cₕ−h. À h = 0 le record vaut 1. On retient les classes où un Aₕ dépasse d’au moins deux le record antérieur R. Alors j = R+1 et j+1 sont atteints ensemble pour la première fois. En effet, pour u < h, les tests u+j et u+j+1 restent sous le plafond M, donc aucun témoin antérieur ne peut être masqué par la troncature. Comme h ≥ 1, j+1 ≤ M−1 ≤ n−1. Les indices sont licites. Les h plus grands que M−2 ne peuvent apporter une telle augmentation. Réciproquement, toute égalité Hⱼ = Hⱼ₊₁ = h avec h+j+1 ≤ M est ainsi détectée.

Chaque test dépend de n modulo l!, donc de n modulo M!. Les classes retenues sont disjointes et chacune a densité 1/M!. Exclure les n < M change un nombre fini de termes. La densité inférieure de l’ensemble des échecs est donc au moins le rapport affiché. Augmenter M conserve les témoins déjà acquis. L’absence de témoin sous le plafond ne prouve aucun succès.

### Deuxième critère, par records de longueurs

Posons Uₗ = min { h ≥ 0 | l! divise Bₕ } pour 1 ≤ l ≤ M. On a Uₗ ≤ l puisque Bₗ/l! est un coefficient binomial. La suite Uₗ est croissante au sens large. Ainsi Xₗ = l−Uₗ commence à 1 et augmente d’au plus une unité à chaque pas. Pour j ≥ 1, la première longueur l telle que Xₗ ≥ j, s’il en existe une, est exactement j+Hⱼ. En effet, Xₗ ≥ j équivaut à Uₗ ≤ l−j, soit l! divisant Bₗ₋ⱼ. Cela utilise la divisibilité Bᵤ | Bᵥ pour u ≤ v.

Deux nouveaux records stricts consécutifs aux longueurs l et l+1 correspondent donc aux premières apparitions de j et j+1 avec le même h. Et réciproquement. On cherche deux records consécutifs à partir de l = 2. La longueur 1 initiale n’est pas à compter comme un premier record de la paire, car le niveau 2 ne peut pas être atteint dès l = 2.

## Justification des deux programmes

Le théorème chinois identifie chaque classe modulo M! à un choix indépendant de classes modulo pᵉ pour chaque premier p ≤ M et e = vₚ(M!). Les poids sont des nombres de classes, multipliés entre premiers puis additionnés pour des états identiques. Les totaux ne dépassent jamais 33! < 2¹²⁸. Les mesures de temps sur la sortie d’erreur ne participent pas aux calculs.

**prefix.cpp.** Pour chaque p, on développe −n chiffre après chiffre en base p. Au niveau i, on ajoute à la valuation de Bₕ le nombre de j entre 1 et h congrus à −n modulo pⁱ. Cela compte une contribution par puissance divisant un facteur, jusqu’à e, ce qui suffit. Si le résidu dépasse M, aucun descendant ne peut contribuer à un niveau supplémentaire et on regroupe les pᵉ⁻ⁱ prolongements. Les capacités locales se combinent par minimum. Après traitement de p, soit L le premier suivant moins un, ou M en fin de calcul. Tous les tests jusqu’à L sont fixés. On lit le préfixe de capacités déjà déterminées et on garde son record. À la première capacité supérieure à L, on conserve le reste pour les premiers suivants, sauf si L−h dépasse déjà le record de deux, auquel cas l’échec est forcé. Une capacité ne pouvant plus battre le record peut être remplacée par zéro, car les minima suivants ne feront que la diminuer. Le poids final des états survivants est soustrait de M!.

**records.cpp.** On prend q = pᵃ, première puissance ≥ M ou pᵉ si ce plafond vient avant. On énumère n modulo q. Quand a < e, au plus un facteur parmi n+1,…,n+M est divisible par q. S’il existe, son supplément de valuation t a poids (p−1)p^(e−a−t−1) pour 0 ≤ t < e−a et poids 1 au plafond e−a, par décompte des relèvements. En son absence tous les prolongements ont les mêmes données. Quand a=e, les valuations tronquées suffisent. On calcule les premiers indices Uₗ locaux en avançant dans les produits. Les contraintes des différents premiers se combinent ici par maximum. Après chaque premier on traite les longueurs devenues définitives et on retient le record courant R et un bit indiquant si la dernière longueur a créé un record. Pour chaque longueur future, remplacer Uₗ par min(Uₗ,l−R) préserve les tests. Les valeurs modifiées ne pourront plus créer de record et le record courant ne redescend jamais. Cela justifie les regroupements sans hypothèse probabiliste.

## Contrôles indépendants et limites

- **brute.cpp** parcourt tous les résidus de 0 à M!−1 pour chaque M de 3 à 10. Il multiplie modulo M!, stocke les premiers h par j puis compare les cases adjacentes. Les effectifs successifs sont 0, 1, 11, 87, 831, 7 416, 76 022, 773 348. Le contrôle Python indépendant va jusqu’à 9.
- **verify.py** repart directement des produits de k facteurs. Il parcourt k en descendant. On peut commencer au départ minimal précédent car ajouter un facteur à droite préserve la divisibilité. Au-delà du seuil de balayage, il résout le produit nul modulo chaque puissance première par relèvement exhaustif des racines, puis recompose toutes les classes et prend le plus petit représentant positif (0 devient n!). Aucun entier au-delà du seuil n’est présumé impossible. Pour k = 1 le premier départ vaut n!.
- Les seuls succès entre 3 et 25 inclus sont **3, 4, 5, 7, 9, 10, 11, 12, 13**. Les échecs sont **6, 8 et tous les entiers de 14 à 25**. Le fichier `checks` donne pour chaque échec n, k, tₖ et tₖ₋₁. Ainsi pour n = 6, t₄ = 7 et t₃ = 8.
- Travail effectué à partir du seul énoncé de la demande, sans consultation des autres travaux ni des programmes de PEM. Les deux algorithmes ont été écrits au cours de cette même contre-expertise. Ils partagent la réduction mathématique. Aucune vérification Lean, expertise humaine, enquête d’antériorité ni comparaison avec le texte original de Martini. Aucune conclusion sur la densité exacte, sur les 88 % du sondage ou sur l’infinité des succès.

## Reproduction

Dans le dossier extrait, sous Linux avec g++ et Python 3.9 ou supérieur, lancer `python3 replay.py 33` sans l’option Python −O. Sans argument, le contrôle s’arrête à 24. Le script compare le balayage direct, les tests individuels et les deux algorithmes aux valeurs archivées. Pour chaque M intermédiaire, on peut passer M en argument. Dans `counts.txt`, chaque ligne donne M, l’effectif puis M!. Les limites 33 sont intentionnelles. Pour aller plus loin il faudrait notamment élargir les poids et revoir les tailles des tableaux.
