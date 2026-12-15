library(dplyr)
library(lubridate)
library(stringr)
library(tidyr)

loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(stringr::str_trim(date_de_tirage)), # conversion en format date
    annee_numero_de_tirage = paste0(
      lubridate::year(date_de_tirage),
      stringr::str_sub(stringr::str_trim(as.character(annee_numero_de_tirage)), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)



## suppression des colonnes  es colonnes concernant le second tirage, celles sur
## les codes gagnants, ainsi que celles nommées : date_de_forclusion, numero_7, devise et …50
loto <- loto |>
  select(
    -contains("second_tirage"),
    -date_de_forclusion,
    -contains("codes_gagnants"),
    -numero_7,
    -devise,
    -`...50`
  )


names(loto)
loto


## export du fichier vers le S3 : 

aws.s3::s3write_using(
  loto,
  FUN = readr::write_csv,
  object = "s3://contriraphael/diffusion/loto.csv",
  bucket = "contriraphael",
  opts = list("region" = "")
)



numeros <- loto |>
  tidyr::pivot_longer(
    cols = starts_with("boule_"),
    values_to = "numero"
  ) |>
  group_by(numero) |>
  summarise(
    nombre_sorties = n(),
    derniere_sortie = max(date_de_tirage)
  )

numeros |>
  arrange(derniere_sortie)


