names(loto)
loto$rapport_du_rang1
mean(loto$rapport_du_rang1, na.rm = TRUE)
min(loto$rapport_du_rang1, na.rm = TRUE)
max(loto$rapport_du_rang1, na.rm = TRUE)




loto$nombre_de_gagnant_au_rang1


loto |>
  mutate(
    moyenne_numeros = rowMeans(across(starts_with("boule_")))
  ) |>
  ggplot(aes(x = moyenne_numeros)) +
  geom_histogram(
    bins = 50,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Distribution de la moyenne des cinq numéros tirés",
    x = "Moyenne des cinq numéros",
    y = "Nombre de tirages"
  ) +
  theme_minimal()

