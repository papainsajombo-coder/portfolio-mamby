
# ============================================================
# PROJET 01 - ANALYSE ECONOMETRIQUE DU CHIFFRE D'AFFAIRES
# Entreprise fictive : SENEGAL DISTRIBUTION SA
# Donnees entierement simulees a des fins pedagogiques
# ============================================================

# 1. Packages
packages <- c("readr", "dplyr", "ggplot2", "corrplot", "car", "lmtest")

a_installer <- packages[!packages %in% installed.packages()[, "Package"]]
if (length(a_installer) > 0) install.packages(a_installer)

invisible(lapply(packages, library, character.only = TRUE))

# 2. Importation des donnees
donnees <- read_csv(
  "data/raw/chiffre_affaires_mensuel.csv",
  show_col_types = FALSE
)

# 3. Preparation
donnees <- donnees %>%
  mutate(date = as.Date(date)) %>%
  arrange(date)

print(dim(donnees))
print(summary(donnees))

# 4. Evolution du chiffre d'affaires
graphique_ca <- ggplot(donnees, aes(x = date, y = chiffre_affaires_fcfa)) +
  geom_line(linewidth = 0.8, color = "#00C9FF") +
  geom_smooth(method = "loess", se = FALSE, color = "#FF4ECD") +
  labs(
    title = "Evolution du chiffre d'affaires mensuel",
    subtitle = "SENEGAL DISTRIBUTION SA - Donnees simulees",
    x = "Date",
    y = "Chiffre d'affaires (FCFA)"
  ) +
  theme_minimal()

print(graphique_ca)

# 5. Matrice de correlation
variables <- donnees %>%
  select(
    chiffre_affaires_fcfa,
    depenses_marketing_fcfa,
    clients_actifs,
    indice_prix,
    jours_feries
  )

matrice <- cor(variables, use = "complete.obs")
print(round(matrice, 3))

# 6. Regression econometrique OLS
modele <- lm(
  chiffre_affaires_fcfa ~
    depenses_marketing_fcfa +
    clients_actifs +
    indice_prix +
    jours_feries,
  data = donnees
)

print(summary(modele))

# 7. Multicollinearite
print(vif(modele))

# 8. Diagnostics des residus
print(dwtest(modele))
print(bptest(modele))

# 9. Export des resultats
write_csv(
  donnees,
  "data/processed/donnees_analysees.csv"
)

capture.output(
  summary(modele),
  file = "reports/resultats_regression_R.txt"
)

ggsave(
  "visualisations/evolution_ca_R.png",
  plot = graphique_ca,
  width = 12,
  height = 6,
  dpi = 300
)

cat("Analyse R terminee avec succes.\\n")
