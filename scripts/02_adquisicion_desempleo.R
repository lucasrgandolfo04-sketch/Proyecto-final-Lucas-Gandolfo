# Adquisicion de datos de ILOSTAT

library(Rilostat)

desempleo <- get_ilostat(
  id = "UNE_2EAP_SEX_AGE_RT_A"
)

write.csv(
  desempleo,
  "datos/originales/desempleo_ilostat.csv",
  row.names = FALSE
)
