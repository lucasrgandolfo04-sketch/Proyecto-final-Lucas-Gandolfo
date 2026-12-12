# Limpieza de datos del Banco Mundial

library(tidyverse)

pib_limpio <- pib_original %>%
  mutate(
    country = str_remove(country, ",.*$"),
    country = str_squish(country)
  ) %>%
  rename(
    pais = country,
    codigo_pais = iso3c,
    anio = year,
    crecimiento_pib = NY.GDP.MKTP.KD.ZG
  ) %>%
  select(codigo_pais, pais, anio, crecimiento_pib) %>%
  mutate(anio = as.integer(anio))

# Verificacion de resultados
glimpse(pib_limpio)
print(dim(pib_limpio))
print(colSums(is.na(pib_limpio)))

# Guardar datos procesados
write_csv(pib_limpio, "datos/procesados/pib_limpio.csv")
