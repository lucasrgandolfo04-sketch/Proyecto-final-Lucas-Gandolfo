# Limpieza de datos de ILOSTAT

library(tidyverse)

paises_iso3 <- c("ARG", "BOL", "BRA", "CHL",
                 "COL", "ECU", "GUY", "PRY",
                 "PER", "SUR", "URY", "VEN")

desempleo_limpio <- desempleo_original %>%
  filter(
    ref_area %in% paises_iso3,
    sex == "SEX_T",
    classif1 == "AGE_YTHADULT_YGE15",
    time >= 2010,
    time <= 2024
  ) %>%
  rename(
    codigo_pais = ref_area,
    anio = time,
    tasa_desempleo = obs_value
  ) %>%
  mutate(anio = as.integer(anio)) %>%
  select(codigo_pais, anio, tasa_desempleo)

# Verificacion de resultados
glimpse(desempleo_limpio)
print(dim(desempleo_limpio))
print(colSums(is.na(desempleo_limpio)))

# Verificacion de duplicados
print(desempleo_limpio %>%
  count(codigo_pais, anio) %>%
  filter(n > 1))

# Guardar datos procesados
write_csv(desempleo_limpio, "datos/procesados/desempleo_limpio.csv")
