
# PROJET 01 — Prévision économétrique du chiffre d'affaires

## Présentation
Étude économétrique du chiffre d'affaires mensuel d'une entreprise fictive :
SENEGAL DISTRIBUTION SA.

Données entièrement simulées à des fins pédagogiques.

Période : janvier 2020 à décembre 2025.

## Objectifs
- Analyse descriptive du chiffre d'affaires.
- Analyse des tendances et de la saisonnalité.
- Analyse des corrélations.
- Régression économétrique OLS.
- Diagnostic des résidus.
- Comparaison des modèles de prévision.
- Prévision du chiffre d'affaires sur six mois.

## Variables
| Variable | Description |
|---|---|
| date | Date mensuelle |
| chiffre_affaires_fcfa | Chiffre d'affaires en FCFA |
| depenses_marketing_fcfa | Dépenses marketing |
| clients_actifs | Nombre de clients actifs |
| indice_prix | Indice des prix simulé |
| jours_feries | Nombre de jours fériés |

## Méthodes
- Statistiques descriptives
- Corrélations de Pearson
- VIF
- Régression OLS
- Durbin-Watson
- Jarque-Bera
- Breusch-Pagan
- Modèle saisonnier naïf
- Holt-Winters

## Performances des modèles

| Modèle | MAE (FCFA) | RMSE (FCFA) | MAPE |
|---|---:|---:|---:|
| Saisonnier naïf | 9 830 919.83 | 12 796 497.30 | 7.79 % |
| Holt-Winters | 4 063 185.11 | 5 279 484.42 | 3.24 % |

## Prévisions janvier-juin 2026

| Mois | CA prévisionnel FCFA |
|---|---:|
| Janvier | 128 614 895 |
| Février | 124 135 860 |
| Mars | 129 973 275 |
| Avril | 129 754 489 |
| Mai | 132 285 933 |
| Juin | 132 484 137 |

## Limites
- Données entièrement simulées.
- Les corrélations ne prouvent pas la causalité.
- Multicolinéarité élevée entre clients actifs et indice des prix.
- Validation effectuée sur une seule période de 12 mois.
- Prévisions ponctuelles, sans intervalles d'incertitude.

## Technologies
Python, Pandas, NumPy, Matplotlib, Statsmodels,
Scikit-learn, JupyterLab et R.

## Portfolio
Projet appliqué à l'analyse financière, l'économétrie
et la prévision de performance.
