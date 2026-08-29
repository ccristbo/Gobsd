################################################################################
# Título: Tarea No1

# Nombre del archivo: TareaNo1.R
# Script que contiene las instrucciones para la Tarea 1, 
# Autor: -- COLOCA TU NOMBRE --
# Fecha: Ago 08, 2026
################################################################################
# Escribe el/los comando(s) en R necesarios después de cada pregunta.
# ¡Algunas preguntas requieren una interpretación de los resultados además del código!

# Hay un total de 17 preguntas.


### Tipos de datos
# 1. ¿Qué comando utilizas para determinar el tipo de un objeto?

# 2. ¿Cuál es el tipo del vector A?
A <- c("2", "3", "4", "5", "6", "7", "8")

# 3. Convierte A en un vector de enteros

# 4. Crea un vector de enteros B que contenga los números del uno al diez

# 5. Crea un nuevo vector C a partir de B que sea de tipo "double" 

# 6. Cambia el tercer valor de B a "3.5"

# 7. ¿Esto afectó el tipo de B? ¿Cómo?


### Lectura de datos
# Descarga los conjuntos de datos Angell.dta (formato de datos Stata) y Angell.txt de este sitio web:
# https://stats.idre.ucla.edu/stata/examples/ara/applied-regression-analysis-by-fox-data-files/

# 8. Lee la versión .dta y guárdala en un objeto llamado angell_stata

# 9. Lee la versión .txt y guárdala en un objeto llamado angell_txt

# 10. Elimina las primeras cinco observaciones en el objeto angell_txt

# 11. Selecciona las columnas 2 y 3 del objeto angell_stata y guárdalas en un nuevo objeto llamado angell_pequeño

# R también viene con muchos conjuntos de datos integrados. El paquete "MASS", por ejemplo, viene con el conjunto de datos "Boston"
# 12. Instala el paquete "MASS", carga el paquete y luego carga el conjunto de datos Boston

# 13. ¿Cuál es el tipo del objeto Boston?

# 14. ¿Cuál es la clase del objeto Boston?

### Funciones
# 15. Escribe una función que calcule la raíz cuadrada de un número entero


# 16. Escribe una función que calcule intervalos de confianza del 95% para una estimación puntual.
# La función debe llamarse "mi_IC"
# Cuando se llame con "mi_IC(2, 0.2)", la salida de la función debería ser
# "El límite superior del IC del 95% para la estimación puntual 2 con error estándar 0.2 es 2.392. El límite inferior es 1.608."
# Nota: la función debe tomar como argumentos una estimación puntual y su error estándar
# Puedes usar la fórmula para el IC del 95%: estimación puntual +/- 1.96*error estándar)
# Para concatenar texto en R: paste() y paste0()

# 17. Escribe una función que convierta todos los números negativos en el siguiente conjunto de datos en NA
# Usa la menor cantidad de código posible y trata de evitar la repetición de código
set.seed(1002)
df <- data.frame(replicate(10, sample(c(1:10, c(-99,-98,-5)), 6, rep = TRUE)))
names(df) <- letters[1:6]
df


