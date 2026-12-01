# proyecto-final

Proyecto Final Fundamentos de Programación para Análisis Económico

## 1. Descripción del proyecto

En este proyecto analizamos la relación entre el volumen comercializado y los 
precios promedio mayoristas de frutas y hortalizas en Chile, entre enero y
noviembre de 2026.

Para realizar el trabajo utilizamos datos públicos de la Oficina de Estudios y 
Políticas Agrarias (ODEPA). A partir de esta información, preparamos la base de 
datos, realizamos un análisis estadístico y estimamos una regresión lineal para 
estudiar la relación entre las variables.

**Integrantes:** Nicole Jara y María José Salinas.

## 2. Pregunta de investigación

¿Cómo se relaciona el volumen comercializado con el precio promedio mayorista de
frutas y hortalizas en los mercados mayoristas de Chile entre enero y noviembre de 2026?

## 3. Fuente de datos

Los datos utilizados fueron obtenidos desde el portal de datos abiertos de ODEPA.

- **Institución:** Oficina de Estudios y Políticas Agrarias (ODEPA).
- **Nombre de la fuente:** Precios mayoristas de frutas y hortalizas año 2026.
- **Enlace:** [https://datos.odepa.gob.cl/dataset/precios-mayoristas-de-frutas-y-hortalizas/resource/580beca0-e87e-4dd4-9e8a-0bd92773f4a6](https://datos.odepa.gob.cl/dataset/precios-mayoristas-de-frutas-y-hortalizas/resource/580beca0-e87e-4dd4-9e8a-0bd92773f4a6)
- **Archivo original:** `odepa_ene-nov-2026.csv`.
- **Formato:** CSV.
- **Período de los datos:** Enero a noviembre de 2026.
- **Fecha de descarga:** 17-11-2026.

## 4. Herramientas utilizadas

Para desarrollar el proyecto trabajamos con R y Stata, ya que cada programa nos
permitió realizar distintas tareas.

### R

Utilizamos R para importar, revisar y limpiar la base de datos original. También 
lo ocupamos para organizar las variables, obtener estadísticas descriptivas y
elaborar las tablas y gráficos que utilizamos en el informe.

Elegimos R porque cuenta con herramientas que facilitan el manejo de grandes 
cantidades de datos y permiten realizar gráficos para presentar los resultados.

### Stata

Utilizamos Stata para revisar la base de datos procesada y realizar el análisis 
econométrico. En este programa estimamos una regresión lineal entre el volumen
comercializado y el precio promedio, utilizando errores estándar robustos.

Elegimos Stata porque permite realizar análisis estadísticos y econométricos,
además de facilitar la interpretación de los resultados.

## 5. Desarrollo del proyecto

### 5.1. Preparación de datos en R

**Responsable: Nicole Jara**

Se desarrolló el script `scripts/01_preparar.R`, en el cual se realizó la 
importación, revisión y limpieza de los datos originales de ODEPA.

Las principales tareas realizadas fueron:

- Importar la base de datos original.
- Revisar la cantidad de registros, variables y sus tipos.
- Comprobar si existían datos faltantes o registros duplicados.
- Ordenar y transformar las variables.
- Revisar que los precios mínimos, promedio y máximos fueran consistentes.
- Identificar posibles valores atípicos en los precios y volúmenes mediante
el rango intercuartílico.
- Conservar los valores atípicos identificados, ya que no necesariamente
correspondían a errores.
- Estandarizar los nombres de las variables.
- Exportar la base preparada para utilizarla en otros programas.

Después de este proceso, la base quedó con 163.400 observaciones y 17 variables.

También se identificaron 3.080 posibles valores atípicos en el precio promedio 
y 7.911 en el volumen comercializado. Estos registros se mantuvieron en la base
para los análisis posteriores.

**Archivos generados:**

- `data/processed/odepa_limpio.csv`
- `data/processed/odepa_limpio.dta`

### 5.2. Análisis en Stata

**Responsable: María José Salinas**

Se desarrolló el script `scripts/02_modelar.do`, utilizando la base de datos que 
fue preparada anteriormente en R.

En esta etapa se realizaron las siguientes actividades:

- Importar la base procesada.
- Revisar las variables y sus características.
- Comprobar que los precios y volúmenes fueran mayores que cero.
- Revisar la consistencia de los datos.
- Estimar una regresión lineal entre el volumen comercializado y el precio promedio.
- Utilizar errores estándar robustos.
- Revisar e interpretar los resultados obtenidos.

El modelo utilizado fue:

PrecioPromedio = β₀ + β₁ Volumen + ε

En la estimación se utilizaron 163.400 observaciones. El coeficiente del volumen 
fue -0,8630 y el R² obtenido fue 0,0044. Estos resultados muestran una relación 
negativa y estadísticamente significativa entre las variables, aunque el volumen
explica una proporción pequeña de las variaciones de los precios.

### 5.3. Resultados y gráficos en R

Se desarrolló el script `scripts/03_resultados.R` para obtener las tablas y 
gráficos utilizados en el informe.

Entre los resultados generados se encuentran:

- Estadísticas descriptivas.
- Comparación de precios entre frutas y hortalizas y tubérculos.
- Evolución mensual de los precios.
- Resultados agrupados por mes y subsector.
- Gráficos para facilitar la comparación e interpretación de los datos.

Los archivos generados se guardan en las carpetas:

- `output/tablas/`
- `output/figuras/`

## 6. Cómo reproducir el proyecto

Para volver a realizar el análisis es necesario tener instalados R, RStudio y 
Stata, además de contar con la base de datos original de ODEPA.

Los scripts deben ejecutarse en el siguiente orden:

**1. Preparación de datos en R**

Abrir RStudio y ejecutar `scripts/01_preparar.R`. Este código importa y prepara 
la base original, dejando los archivos procesados en la carpeta `data/processed/`.

**2. Análisis en Stata**

Abrir Stata y ejecutar `scripts/02_modelar.do`. Este código utiliza la base 
procesada en formato DTA y realiza la revisión de los datos y la estimación de 
la regresión lineal.

**3. Elaboración de resultados en R**

Volver a RStudio y ejecutar `scripts/03_resultados.R`. Este código genera las 
tablas y gráficos que se utilizan para presentar los resultados de la investigación.

Es importante ejecutar los códigos en este orden, porque cada etapa utiliza 
archivos que se generan en la anterior. También se debe mantener la organización
de las carpetas para que las rutas de los archivos funcionen correctamente.

## 7. Archivos de gran tamaño

GitHub tiene un límite de 100 MB para los archivos que se suben de forma habitual.
Si la base de datos original supera ese tamaño, se debe descargar directamente 
desde el portal de ODEPA, utilizando el enlace indicado en la sección de fuentes.

Una vez descargado, el archivo debe guardarse en la carpeta `data/raw/` con el
nombre `odepa_ene-nov-2026.csv`, para que los códigos puedan encontrarlo y utilizarlo.

## 8. Estructura del repositorio

- `data/raw/`: contiene la base de datos original descargada desde ODEPA.
- `data/processed/`: contiene las bases de datos que fueron preparadas en R.
- `scripts/`: contiene los códigos utilizados en R y Stata.
- `output/figuras/`: contiene los gráficos generados.
- `output/tablas/`: contiene las tablas con los resultados.
- `README.md`: contiene la información general del proyecto y las instrucciones
para reproducir el análisis.

## 9. Estado del proyecto

Se completaron las etapas de preparación de datos, análisis en Stata y 
elaboración de resultados en R. Se revisó la base original, se realizaron las
transformaciones necesarias y se estimó un modelo de regresión lineal para
analizar la relación entre el volumen comercializado y el precio promedio.

Finalmente, se elaboraron las tablas y gráficos que permitieron interpretar los 
resultados y responder la pregunta de investigación.

## 10. Declaración de autoría humana y uso de tecnologías digitales emergentes

- **Integrantes y responsabilidades:** Nicole Jara y María José Salinas. Ambas 
participamos en la elección del tema, definición de la pregunta de investigación 
y organización del trabajo. Nicole estuvo a cargo de preparar y limpiar los datos 
en R, mientras que María José estuvo a cargo del análisis en Stata. Ambas revisamos
los resultados y participamos en la elaboración del informe.

- **Herramienta de IA utilizada:** ChatGPT.

- **Para qué se usó:** Utilizamos ChatGPT como apoyo para resolver dudas sobre 
los códigos de R y Stata, entender algunos comandos, corregir errores que fueron 
apareciendo durante el trabajo y comprender los resultados obtenidos. También nos 
ayudó con la estructura y organización de algunas partes del informe.

- **Qué hizo el equipo:** Nosotras definimos el tema y la pregunta de 
investigación, buscamos y descargamos los datos de ODEPA, desarrollamos y 
ejecutamos los códigos, revisamos la información, realizamos los análisis y 
elaboramos las tablas y gráficos. También interpretamos los resultados y 
redactamos las conclusiones del trabajo.

- **Verificación:** Revisamos y ejecutamos los códigos para comprobar que
funcionaran correctamente y que los resultados obtenidos correspondieran a los
datos utilizados. Además, nos aseguramos de comprender los procedimientos 
realizados y poder explicar el trabajo desarrollado.
