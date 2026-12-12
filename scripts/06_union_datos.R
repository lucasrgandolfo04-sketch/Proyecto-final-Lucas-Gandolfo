# Union de las dos fuentes de datos

library(tidyverse)

# Cantidad de filas antes de la union
print(nrow(pib_limpio))
print(nrow(desempleo_limpio))

# Verificar observaciones sin correspondencia
print(anti_join(pib_limpio, desempleo_limpio,
  by = c("codigo_pais", "anio")))

print(anti_join(desempleo_limpio, pib_limpio,
  by = c("codigo_pais", "anio")))

# Union mediante pais y anio
datos_finales <- inner_join(
  pib_limpio,
  desempleo_limpio,
  by = c("codigo_pais", "anio"),
  relationship = "one-to-one"
)

# Verificaciones posteriores
print(dim(datos_finales))
glimpse(datos_finales)
print(colSums(is.na(datos_finales)))
print(count(datos_finales, pais))

print(datos_finales %>%
  count(codigo_pais, anio) %>%
  filter(n > 1))

# Guardar la base integrada
write_csv(datos_finales, "datos/procesados/datos_finales.csv")
