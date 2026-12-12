# Visualizaciones del proyecto

library(tidyverse)

grafico1 <- ggplot(
resumen_paises,
aes(
x = reorder(pais, desempleo_promedio),
y = desempleo_promedio,
fill = pais == "Paraguay"
)
) +
geom_col() +
coord_flip() +
scale_fill_manual(
values = c("grey70", "#2563EB"),
guide = "none"
) +
labs(
title = "Desempleo promedio en Sudamerica",
subtitle = "Periodo 2010-2024",
x = NULL,
y = "Tasa de desempleo (%)",
caption = "Fuente: ILOSTAT"
) +
theme_minimal()
print(grafico1)

grafico2 <- ggplot(
resumen_paises,
aes(
x = reorder(pais, pib_promedio),
y = pib_promedio,
fill = pais == "Paraguay"
)
) +
geom_col() +
coord_flip() +
scale_fill_manual(
values = c("grey70", "#2563EB"),
guide = "none"
) +
labs(
title = "Crecimiento economico en Sudamerica",
subtitle = "Promedio anual del periodo 2010-2024",
x = NULL,
y = "Crecimiento del PIB (%)",
caption = "Fuente: Banco Mundial"
) +
theme_minimal()
print(grafico2)

grafico3 <- ggplot(
datos_finales,
aes(
x = crecimiento_pib,
y = tasa_desempleo
)
) +
geom_point(
aes(color = pais == "Paraguay"),
alpha = 0.7,
size = 2.5
) +
geom_smooth(
method = "lm",
formula = y ~ x,
se = FALSE,
color = "black"
) +
scale_color_manual(
values = c("grey60", "#2563EB"),
labels = c("Otros paises", "Paraguay"),
name = NULL
) +
labs(
title = "Crecimiento economico y desempleo",
subtitle = "180 observaciones entre 2010 y 2024",
x = "Crecimiento del PIB (%)",
y = "Tasa de desempleo (%)",
caption = "Fuentes: Banco Mundial e ILOSTAT"
) +
theme_minimal()
print(grafico3)

paraguay <- datos_finales %>%
filter(codigo_pais == "PRY") %>%
arrange(anio)
paraguay_largo <- paraguay %>%
pivot_longer(
cols = c(crecimiento_pib, tasa_desempleo),
names_to = "indicador",
values_to = "valor"
)
grafico4 <- ggplot(
paraguay_largo,
aes(
x = anio,
y = valor,
color = indicador
)
) +
geom_line(linewidth = 1) +
geom_point(size = 2) +
scale_color_manual(
values = c("#2563EB", "#D97706"),
labels = c(
"Crecimiento del PIB",
"Tasa de desempleo"
),
name = NULL
) +
scale_x_continuous(
breaks = seq(2010, 2024, 2)
) +
labs(
title = "Evolucion economica de Paraguay",
subtitle = "Periodo 2010-2024",
x = "Anio",
y = "Porcentaje (%)",
caption = "Fuentes: Banco Mundial e ILOSTAT"
) +
theme_minimal()
print(grafico4)

grafico5 <- ggplot(
correlacion_paises,
aes(
x = reorder(pais, correlacion),
y = correlacion,
fill = pais == "Paraguay"
)
) +
geom_col() +
coord_flip() +
scale_fill_manual(
values = c("grey70", "#2563EB"),
guide = "none"
) +
scale_y_continuous(
limits = c(-1, 1)
) +
labs(
title = "Correlacion entre PIB y desempleo",
subtitle = "Coeficiente de Pearson por pais",
x = NULL,
y = "Correlacion de Pearson",
caption = "Elaboracion propia con datos del Banco Mundial e ILOSTAT"
) +
theme_minimal()
print(grafico5)
