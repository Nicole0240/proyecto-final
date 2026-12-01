* ============================================================
* Proyecto: Precios mayoristas de frutas y hortalizas - ODEPA
* Integrantes: Nicole Jara y Maria Jose Salinas
* Programa: Stata 18
* Archivo: 02_modelar.do
* Objetivo: Estimar la relacion entre volumen y precio promedio
* ============================================================
* 1. Limpiar memoria
clear all
 //Eliminar los datos y elementos almacenados previamente en la memoria de Stata.
* 2. Cerrar posibles registros anteriores
capture log close
// Cierra cualquier archivo de registro que pudiera encontrarse abierto.

* ============================================================
* 2. INICIO DEL REGISTRO DE RESULTADOS
* ------------------------------------------------------------
log using "analisis_precios.log", text replace
//Guarda los resultados y procedimientos ejecutados durante el analisis en un archivo de texto.

* ============================================================
* 3. CARGA DE LA BASE DE DATOS LIMPIA
* ------------------------------------------------------------
use "data/processed/odepa_limpio.dta" , clear 
//Carga la base de datos limpia de ODEPA en formato Stata para comenzar el analisis.

* ============================================================
* 4. DESCRIPCION GENERAL DE LA BASE DE DATOS
* ------------------------------------------------------------
describe
//Identifica las variables, sus tipos de datos, formatos y etiquetas.
count
//Cuenta el total de observaciones.

* ============================================================
* 5. REVISION DE LAS OBSERVACIONES
* ------------------------------------------------------------
list in 1/10

//Permite visualizar los primeros diez registros para comprobar la informacion contenida en la base de datos.


list in -10/l
//Permite visualizar los ultimos diez registros de la base de datos.

* ============================================================
* 6. IDENTIFICACION DE REGISTROS DUPLICADOS
* ------------------------------------------------------------
duplicates report
//Identifica observaciones duplicadas considerando todas las variables de la base de datos.

* ============================================================
* 7. IDENTIFICACION DE VALORES FALTANTES
* ------------------------------------------------------------
misstable summarize
//Identifica las variables que presentan valores faltantes y muestra su cantidad.

* ============================================================
* 8. ESTADISTICAS DESCRIPTIVAS GENERALES
* ------------------------------------------------------------
summarize
 //Calcula estadisticas basicas de las variables numericas, incluyendo media, desviacion estandar, valor minimo y valor maximo.

* ============================================================
* 9. ESTADISTICAS DESCRIPTIVAS DE PRECIOS Y VOLUMEN
* ------------------------------------------------------------
summarize Volumen precio_minimo precio_maximo precio_promedio, detail
//Presenta estadisticas detalladas de las  de precios y volumen, incluyendo mediana,percentiles y dispersion de los datos.

* ============================================================
* 10. IDENTIFICACION Y ANALISIS DE VALORES ATIPICOS
* ------------------------------------------------------------
tabulate outlier_precio
//Identifica la cantidad de observaciones clasificadas como valores atipicos en los precios.

tabulate outlier_volumen
//Identifica la cantidad de observaciones clasificadas como valores atipicos en el volumen.

count if outlier_precio == 1

count if outlier_volumen == 1
//Calcula la cantidad total de registros identificados como atipicos en cada variable.

* ============================================================
* 11. ANALISIS DE FRECUENCIAS POR REGION
* ------------------------------------------------------------
tabulate Region
//Identifica la cantidad de registros correspondientes a cada region.


* ============================================================
* 12. ANALISIS DE FRECUENCIAS POR MERCADO
* ------------------------------------------------------------

tabulate Mercado

//Identifica la cantidad de registros correspondientes a cada mercado.


* ============================================================
* 13. ANALISIS DE FRECUENCIAS POR SUBSECTOR
* ------------------------------------------------------------
tabulate Subsector
// Presenta la distribucion de observaciones segun el subsector de los productos.

* ============================================================
* 14. ANALISIS DE FRECUENCIAS POR PRODUCTO
* ------------------------------------------------------------
tabulate Producto
//Identifica los productos registrados  y la frecuencia de sus observaciones.

* ============================================================
* 15. ANALISIS DE FRECUENCIAS POR CALIDAD
* ------------------------------------------------------------
tabulate Calidad
//Identifica la frecuencia de registros segun la calidad de los productos.

* ============================================================
* 16. REVISION DE COHERENCIA DE PRECIOS
* ============================================================

* Identificar registros donde el precio minimo supera al maximo
count if precio_minimo > precio_maximo
//Cuenta las observaciones donde el precio minimo es mayor que el precio maximo, permitiendo detectar posibles inconsistencias.

* Identificar precios promedio fuera del rango minimo-maximo
count if precio_promedio < precio_minimo
//Cuenta los registros donde el precio promedio es inferior al precio minimo.

count if precio_promedio > precio_maximo
//Cuenta los registros donde el precio promedio supera al precio maximo.

* Revisar valores iguales a cero o negativos
count if precio_minimo <= 0
//Identifica registros que presentan precios minimos iguales o inferiores a cero.

count if precio_promedio <= 0
//Identifica registros que presentan precios promedio iguales o inferiores a cero.

count if precio_maximo <= 0
//Identifica registros que presentan precios maximos iguales o inferiores a cero.

count if Volumen <= 0
//Identifica registros que presentan volumenes iguales o inferiores a cero.

* ============================================================
* 17. ESTIMACION DEL MODELO ECONOMETRICO
* ============================================================

* Estimar la relacion entre volumen y precio promedio
* Se excluyen observaciones sin datos validos para ambas variables
regress precio_promedio Volumen if precio_promedio > 0 & Volumen > 0, vce(robust)
//Estima una regresion lineal para analizar la relacion entre el volumen y el precio promedio, utilizando errores estandar robustos.

* Guardar los resultados de la estimacion
estimates store modelo1
//Almacena los resultados del modelo estimado en la memoria de Stata para utilizarlos posteriormente.

* ============================================================
* 18. GUARDAR RESULTADOS
* ============================================================

* Guardar tabla de resultados de la regresion
estimates save "modelo_precios.ster", replace
//Guarda los resultados del modelo estimado en un archivo para poder recuperarlos posteriormente.

* Cerrar registro de resultados
log close
//Finaliza y cierra el archivo de registro que contiene los resultados y procedimientos ejecutados.