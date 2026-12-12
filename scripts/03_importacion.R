# Importacion y verificacion de datos

library(tidyverse)

pib_original <- read_csv("datos/originales/pib_banco_mundial.csv")
desempleo_original <- read_csv("datos/originales/desempleo_ilostat.csv")

# Verificacion de dimensiones
print(dim(pib_original))
print(dim(desempleo_original))

# Estructura de los datos
glimpse(pib_original)
glimpse(desempleo_original)

# Problemas de importacion
print(problems(pib_original))
print(problems(desempleo_original))

# Identificacion de valores faltantes
print(colSums(is.na(pib_original)))
print(colSums(is.na(desempleo_original)))
