# Analisis de correlacion de Pearson

library(tidyverse)

# Correlacion general
correlacion_general <- cor(
  datos_finales$crecimiento_pib,
  datos_finales$tasa_desempleo,
  method = "pearson"
)

print(correlacion_general)

# Correlacion individual por pais
correlacion_paises <- datos_finales %>%
  group_by(pais) %>%
  summarise(
    correlacion = cor(
      crecimiento_pib,
      tasa_desempleo,
      method = "pearson"
    ),
    .groups = "drop"
  ) %>%
  arrange(correlacion)

print(correlacion_paises, n = Inf)

write_csv(correlacion_paises, "datos/procesados/correlacion_paises.csv")
