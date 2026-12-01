#' Proyecto Final - Fundamentos de Programación para Análisis Económico
#' Tema: Volumen comercializado y precios mayoristas de frutas y hortalizas
#' Integrantes: Nicole Jara y María José Salinas
#' Objetivo: Elaborar tablas y graficos descriptivos


#' 1. Cargar paquetes
library(dplyr)
library(ggplot2)
library(scales)


#' 2. Definir colores
azul <- "#223c6a"
oro <- "#e69b0a"


#' 3. Crear carpetas de resultados
dir.create("output", showWarnings = FALSE)
dir.create("output/tablas", showWarnings = FALSE, recursive = TRUE)
dir.create("output/figuras", showWarnings = FALSE, recursive = TRUE)


#' 4. Cargar la base de datos limpia
odepa <- read.csv("data/processed/odepa_limpio.csv",
                  check.names = FALSE)

#' Convertir la fecha al formato correspondiente
odepa$Fecha <- as.Date(odepa$Fecha)

#' Revisar las dimensiones y estructura de la base
dim(odepa)
str(odepa)

#' Revisar el periodo de los datos
range(odepa$Fecha, na.rm = TRUE)


#' 5. Seleccionar observaciones validas para el analisis
odepa_resultados <- odepa |>
  filter(
    !is.na(Fecha),
    !is.na(Volumen),
    !is.na(precio_promedio),
    Volumen > 0,
    precio_promedio > 0)

#' Revisar la cantidad de observaciones utilizadas
nrow(odepa_resultados)


#' 6. Crear variable de mes
odepa_resultados <- odepa_resultados |>
  mutate(
    mes = factor(
      format(Fecha, "%Y-%m"),
      levels = sort(unique(format(Fecha, "%Y-%m")))))


#' 7. Tablas descriptivas

##' 7.1 Estadisticas descriptivas generales
tabla_descriptiva <- odepa_resultados |>
  summarise(
    observaciones = n(),
    volumen_media = mean(Volumen),
    volumen_mediana = median(Volumen),
    volumen_desviacion = sd(Volumen),
    volumen_minimo = min(Volumen),
    volumen_maximo = max(Volumen),
    precio_media = mean(precio_promedio),
    precio_mediana = median(precio_promedio),
    precio_desviacion = sd(precio_promedio),
    precio_minimo = min(precio_promedio),
    precio_maximo = max(precio_promedio))

tabla_descriptiva

write.csv(
  tabla_descriptiva,
  "output/tablas/estadisticas_descriptivas.csv",
  row.names = FALSE)


##' 7.2 Estadisticas descriptivas por subsector
tabla_subsector <- odepa_resultados |>
  group_by(Subsector) |>
  summarise(
    observaciones = n(),
    volumen_mediana = median(Volumen),
    precio_mediana = median(precio_promedio),
    precio_media = mean(precio_promedio),
    .groups = "drop")

tabla_subsector

write.csv(
  tabla_subsector,
  "output/tablas/resultados_por_subsector.csv",
  row.names = FALSE)


##' 7.3 Evolucion mensual general
tabla_mensual <- odepa_resultados |>
  group_by(mes) |>
  summarise(
    observaciones = n(),
    volumen_mediana = median(Volumen),
    volumen_p25 = quantile(Volumen, 0.25),
    volumen_p75 = quantile(Volumen, 0.75),
    precio_mediana = median(precio_promedio),
    precio_p25 = quantile(precio_promedio, 0.25),
    precio_p75 = quantile(precio_promedio, 0.75),
    .groups = "drop")

tabla_mensual

write.csv(
  tabla_mensual,
  "output/tablas/resultados_mensuales.csv",
  row.names = FALSE)


##' 7.4 Evolucion mensual por subsector
tabla_mensual_subsector <- odepa_resultados |>
  group_by(Subsector, mes) |>
  summarise(
    observaciones = n(),
    volumen_mediana = median(Volumen),
    precio_mediana = median(precio_promedio),
    precio_p25 = quantile(precio_promedio, 0.25),
    precio_p75 = quantile(precio_promedio, 0.75),
    .groups = "drop")

tabla_mensual_subsector

write.csv(
  tabla_mensual_subsector,
  "output/tablas/resultados_mensuales_subsector.csv",
  row.names = FALSE)


#' 8. Gráficos descriptivos

#' 8.1 Precio mediano por subsector
grafico1 <- ggplot(
  tabla_subsector,
  aes(x = Subsector, y = precio_mediana, fill = Subsector)) +
  geom_col() +
  scale_fill_manual(values = c(azul, oro)) +
  scale_y_continuous(labels = scales::label_comma()) +
  labs(
    title = "Precio mediano por subsector",
    x = "Subsector",
    y = "Precio promedio mediano",
    caption = "Fuente: Elaboracion propia con datos de ODEPA (2026).") +
  theme_minimal() +
  theme(
    legend.position = "none")

grafico1

ggsave(
  "output/figuras/grafico_precios_subsector.png",
  grafico1,
  width = 9,
  height = 6,
  dpi = 300)


#' 8.2 Evolucion mensual de los precios por subsector
grafico2 <- ggplot(
  tabla_mensual_subsector,
  aes(
    x = mes,
    y = precio_mediana,
    color = Subsector,
    group = Subsector)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 2) +
  scale_color_manual(values = c(azul, oro)) +
  scale_y_continuous(labels = scales::label_comma()) +
  labs(
    title = "Evolucion mensual de los precios por subsector",
    x = "Mes",
    y = "Precio promedio mediano",
    color = "Subsector",
    caption = "Fuente: Elaboracion propia con datos de ODEPA (2026).") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    plot.caption = element_text(hjust = 0))

grafico2

ggsave(
  "output/figuras/grafico_evolucion_precio.png",
  grafico2,
  width = 10,
  height = 6,
  dpi = 300)

