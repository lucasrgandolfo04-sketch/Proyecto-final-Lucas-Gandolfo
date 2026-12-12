# Adquisicion de datos del Banco Mundial

library(WDI)

paises <- c("AR", "BO", "BR", "CL", "CO", "EC",
            "GY", "PY", "PE", "SR", "UY", "VE")

pib <- WDI(
  country = paises,
  indicator = "NY.GDP.MKTP.KD.ZG",
  start = 2010,
  end = 2024
)

write.csv(
  pib,
  "datos/originales/pib_banco_mundial.csv",
  row.names = FALSE
)
