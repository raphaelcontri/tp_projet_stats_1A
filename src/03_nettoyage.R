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
