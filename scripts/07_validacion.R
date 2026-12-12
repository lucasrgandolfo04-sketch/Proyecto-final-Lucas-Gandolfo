# Validacion de la base integrada

library(tidyverse)

# Cobertura de los datos
print(range(datos_finales$anio))
print(n_distinct(datos_finales$codigo_pais))
print(count(datos_finales, anio))

# Validaciones automaticas
stopifnot(
  nrow(datos_finales) == 180,
  ncol(datos_finales) == 5,
  n_distinct(datos_finales$codigo_pais) == 12,
  all(datos_finales$anio %in% 2010:2024),
  !anyNA(datos_finales),
  !anyDuplicated(datos_finales[c("codigo_pais", "anio")]),
  all(datos_finales$tasa_desempleo >= 0),
  all(datos_finales$tasa_desempleo <= 100)
)

print("Todas las validaciones fueron superadas")
