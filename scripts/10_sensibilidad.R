# Analisis de sensibilidad

library(tidyverse)

datos_sin_guyana <- datos_finales %>%
  filter(codigo_pais != "GUY")

correlacion_sin_guyana <- cor(
  datos_sin_guyana$crecimiento_pib,
  datos_sin_guyana$tasa_desempleo
)

print(correlacion_general)
print(correlacion_sin_guyana)
