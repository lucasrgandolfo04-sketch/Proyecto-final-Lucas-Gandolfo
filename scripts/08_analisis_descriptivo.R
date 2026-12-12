# Analisis estadistico descriptivo

library(tidyverse)

resumen_paises <- datos_finales %>%
  group_by(pais) %>%
  summarise(
    observaciones = n(),
    pib_promedio = mean(crecimiento_pib),
    desempleo_promedio = mean(tasa_desempleo),
    desempleo_minimo = min(tasa_desempleo),
    desempleo_maximo = max(tasa_desempleo),
    .groups = "drop"
  ) %>%
  arrange(desempleo_promedio)

print(resumen_paises, n = Inf, width = Inf)

write_csv(resumen_paises, "datos/procesados/resumen_paises.csv")
