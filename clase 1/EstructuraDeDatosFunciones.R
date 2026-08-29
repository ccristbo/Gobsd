################################################################################
# Título: Estructuras de Datos en R -- basado en: Estructuras de Datos

# Nombre del archivo: estructuras_datos_funciones.R
# Script sobre los conceptos básicos de las estructuras de datos en el lenguaje de 
# programación estadística en R y conceptos básicos de programación funcional
# Autor: Carlos Cristiano
# Nota: Basado principalmente en "Advanced R", primera edición, por H. Wickham
# Fecha: Agosto, 2026
################################################################################

# Las estructuras de datos básicas en R son los vectores
## Los vectoress vienen en dos tipos: vectores atómicos y listas

## Todos los elementos de los vectores atómicos deben ser del mismo tipo, 
## mientras que las listas permiten diferentes tipos

## Los tipos de datos son (los tipos Raw y Complex son raramente utilizados)
### Lógico
Vector.logico <- c(TRUE, FALSE, FALSE, TRUE)
typeof(Vector.logico)

### Entero (1, 2, 3, 4, 5...)
Vector.entero <- c(1L, 5L, 3L)
typeof(Vector.entero)

### Double
Vector.double <- c(2.3, 5.6, 5.5424365)
typeof(Vector.double)

### Carácter
Vector.caracter <- c("Rubén", "Amy", "George", "Harry")
typeof(Vector.caracter)

# Probar si un vector es un vector atómico
is.atomic(Vector.double)

# Probar si un vector es de un cierto tipo
is.double(Vector.double)
is.character(Vector.double)
is.logical(Vector.double)
is.integer(Vector.double)

#### Podemos convertir algunos tipos en otros
# Ej. lógico a entero

as.integer(Vector.logico) # TRUE se convierte en 1, FALSE en 0
as.character(Vector.double) # Obviamente, podemos representar números como texto

##### Listas: Segunda estructura básica de datos en R
# Las listas son combinaciones de (diferentes) tipos de vectores atómicos, 
# pero también de otras listas
mi.lista <- list(1:4, c("Rubén", "Amy", "Rebecca"), c(TRUE, FALSE, FALSE, TRUE))
str(mi.lista)

mi.lista.2 <- list(1:4, c("Rubén", "Amy", "Rebecca"), c(TRUE, FALSE, FALSE, TRUE), 
                   list(1:4, c("Rubén", "Amy", "Rebecca")))
str(mi.lista.2)

# Combinar listas en una sola lista con c()
str(c(mi.lista.2, mi.lista))

# En general, las listas son muy poderosas porque pueden contener mucha información diferente!

#### Atributos
# Podemos añadir atributos adicionales a los objetos en R (como nombres u otros metadatos)
y <- 1:10
attr(y, "mi_atributo") <- "Esto es un vector"
attr(y, "mi_atributo")
str(attributes(y))

### Nombres
# Añadir nombres al crear un vector (nota que no todos los elementos de un vector necesitan nombres)
y <- c(a = 1, 2, 3)
names(y)

# O usando la función names()
v <- c(1, 2, 3)
names(v) <- c('a')
names(v)

# Por defecto, los vectores no tienen nombres
z <- c(1, 2, 3)
names(z)

# Usar unname() para quitar los nombres

#### Factores
# Con datos de ciencias sociales, a menudo tenemos factores (ej., bajo, medio, alto nivel educativo)
# Un factor es un vector que sólo puede contener valores predefinidos
# Los factores se construyen sobre vectores enteros utilizando dos atributos: 
# la clase "factor" (que los hace comportarse de manera diferente a los vectores enteros regulares) 
# y "niveles", que define el conjunto de valores permitidos.

x <- factor(c("a", "b", "b", "a"))
x
class(x)
levels(x)

# Error común: Usar valores que no están en los niveles
x[2] <- "c"
x

# Necesitamos añadir el nivel primero
levels(x) <- c("a", "b", "c") # Nota: ¡Los factores pueden tener niveles sin observaciones en los datos!
x[2] <- "c"
x

####### Matrices y Arrays
## Cuando añadimos un atributo "dim" a un vector, podemos convertir el vector en un array multidimensional
## Lo más interesante (y popular) son las matrices (¡piensa en todo lo relacionado con Estadística y Matemáticas!)
## Una matriz es un array bidimensional (filas y columnas)
## Los arrays con más de dos dimensiones apenas se usan, ¡pero debemos saber qué son!

# Dos argumentos escalares para especificar filas y columnas
a <- matrix(1:6, ncol = 3, nrow = 2)

# También puedes modificar un objeto in situ estableciendo dim()
c <- 1:6 ## Vector de 6 elementos
dim(c) <- c(3, 2) # convertido en matriz con 3 filas y 2 columnas
c

dim(c) <- c(2, 3) # Cambiar a 2 filas y 3 columnas
c # ¡Observa cómo se llenan las filas y columnas con valores (columnas antes que filas)!

# También se pueden asignar nombres de filas y columnas a una matriz
rownames(a) <- c("A", "B")
colnames(a) <- c("a", "b", "c")
a

# Para combinar matrices, usa cbind() y rbind() en lugar de c()
cbind(a, c)
# Nota que las matrices deben tener la misma longitud de filas (cbind) o columnas (rbind)!
dim(c) <- c(3, 2)
cbind(a, c)

##### Dataframes
## Los dataframes (df) son la forma más común de almacenar datos en R
# Técnicamente, un df es una lista de vectores de igual longitud con una estructura bidimensional
# Es decir, también podemos trabajar con colnames() o, equivalentes, names() (también podríamos decir, nombres de variables en un conjunto de datos) y rownames() (menos común)
# length() es la longitud de la lista subyacente, ncol() y nrow() cuentan columnas y filas

# Crear un dataframe, por ejemplo, por
df <- data.frame(x = c(1,1,2,4), y = c("a", "b", "c","a"))
str(df)

# Combinación de diferentes df como combinar matrices (es decir, cbind() y rbind())

# Nota final: Como los df son listas de vectores, una columna también puede contener una lista!
dfl <- data.frame(x = 1:3, y = I(list(1:2, 1:3, 1:4)))
str(dfl)

# Sin embargo, nota que la lista debe tener el número correcto de "filas"!
dfl <- data.frame(x = 1:3, y = I(list(1:2, 1:3, 1:4, 1:3)))
str(dfl)

################################################################################
### Programación Funcional en R -- basado en AR10: Programación Funcional########
################################################################################
### ¡Principalmente copié código del capítulo y lo comenté con explicaciones adicionales!

# Generar un conjunto de datos de ejemplo con valores negativos que indican algún tipo de datos faltantes
# como no respuesta a ítems o no sabe en datos de encuestas
set.seed(1014)
df <- data.frame(replicate(6, sample(c(1:10, -99), 6, rep = TRUE)))
names(df) <- letters[1:6]
df

# Como los valores faltantes están representados en R por "NA", necesitamos convertir
# -99 a NA
# Desafortunadamente, tenemos múltiples columnas con -99

# Una solución de copiar y pegar (propensa a errores) podría verse así
df$a[df$a == -99] <- NA
df$b[df$b == -99] <- NA
df$c[df$c == -98] <- NA
df$d[df$d == -99] <- NA
df$e[df$e == -99] <- NA
df$f[df$g == -99] <- NA

# Sin embargo, cometimos algunos errores ("df$c == -98..." en lugar de "...-99..."
# y "df$f[df$g == -99]..." en lugar de "df$f[df$f...]")

# Para evitar tal copia y pegado largo y propenso a errores, podríamos escribir una función
# comenzamos con function(), luego definimos los parámetros que la función puede tomar (x)
# y seguimos function() con {}. ¡Dentro de {}, le decimos a la función qué hacer!
set.seed(1014)
df <- data.frame(replicate(6, sample(c(1:10, -99), 6, rep = TRUE)))
names(df) <- letters[1:6]
df

corregir_faltantes <- function(x) {
  x[x == -99] <- NA # leer: reemplazar el subconjunto de valores en x donde x es igual a -99 con NA!
  x
}
df$a <- corregir_faltantes(df$a)
df$b <- corregir_faltantes(df$b)
df$c <- corregir_faltantes(df$c)
df$d <- corregir_faltantes(df$d)
df$e <- corregir_faltantes(df$e)
df$f <- corregir_faltantes(df$e)

# ¡Todavía necesitamos aplicarlo a cada columna!
# ¡También podríamos aplicarlo a una lista de todas las columnas! l(ist)apply --> lapply!
set.seed(1014)
df <- data.frame(replicate(6, sample(c(1:10, -99), 6, rep = TRUE)))
names(df) <- letters[1:6]
df

df[] <- lapply(df, corregir_faltantes) # ¿Por qué necesitamos df[]? Sin [], el dataframe se 
# simplificaría a una lista, ya que una lista es una versión simplificada de un dataframe, y lapply es 
# una función que simplifica.

# También podemos aplicar la función a algunas columnas del dataframe. Aquí, solo las primeras cinco columnas.
set.seed(1014)
df <- data.frame(replicate(6, sample(c(1:10, -99), 6, rep = TRUE)))
names(df) <- letters[1:6]
df
df[1:5] <- lapply(df[1:5], corregir_faltantes)


# Sin embargo, ¿qué deberíamos hacer si necesitamos corregir múltiples valores?
# Podríamos nuevamente copiar y pegar, pero debe haber una solución más elegante.

# La solución más elegante utiliza closures (es decir, funciones que crean y retornan funciones,
# encierran el entorno de la función principal y pueden acceder a todas sus variables).
# Aquí, la función interna es la misma que la anterior, pero en lugar de suministrar el argumento directamente,
# tenemos una segunda función que nos permite producir una función para cada valor de NA.

corregir_faltantes_con_closure <- function(valor_na) {
  function(x) {
    x[x == valor_na] <- NA
    x
  }
}
corregir_faltantes_99 <- corregir_faltantes_con_closure(-99) ## Podrías elegir cualquier valor
corregir_faltantes_999 <- corregir_faltantes_con_closure(-999)

# Pero aún necesitamos dos funciones diferentes.
corregir_faltantes_99(c(-99, -999))
corregir_faltantes_999(c(-99, -999))

# También podríamos añadir un argumento extra a nuestra función (valor_na)
corregir_faltantes <- function(x, valor_na) {
  x[x == valor_na] <- NA
  x
}

set.seed(1014)
df <- data.frame(replicate(6, sample(c(1:10, c(-99, -98)), 6, rep = TRUE)))
names(df) <- letters[1:6]
df

corregir_faltantes(df, -99)
corregir_faltantes(df, -98)

# ¿Qué pasa si queremos suministrar múltiples valores NA en una llamada a la función?
# Podríamos añadir un bucle for.
corregir_faltantes <- function(x, valores_na) {
  for (y in valores_na) { # por cada valor y en valores_na
    x[x == y] <- NA    # reemplazar x donde x == y con NA
  }
  x
}
library(magrittr)
corregir_faltantes(df, c(-98, -99)) %>% View()

### Ahora pasamos a la exploración de datos, algunas estadísticas descriptivas.
### Problema similar: Código duplicado.

mean(df$a)
median(df$a)
sd(df$a)
mad(df$a)
IQR(df$a)

mean(df$b)
median(df$b)
sd(df$b)
mad(df$b)
IQR(df$b)

## Una solución
resumen <- function(x) {
  c(mean(x, na.rm = TRUE),
    median(x, na.rm = TRUE),
    sd(x, na.rm = TRUE),
    mad(x, na.rm = TRUE),
    IQR(x, na.rm = TRUE))
}

lapply(df, resumen)

# Aún tenemos todos los argumentos x y na.rm muchas veces.
# Solución: Almacenar funciones en listas y llamarlas desde dentro de otra función.
resumen <- function(x) {   # función 1
  funciones <- c(mean, median, sd, mad, IQR) # almacena funciones en una lista
  lapply(funciones, function(f) f(x, na.rm = TRUE)) # aplica la lista de funciones a la lista.
}

# Para entender qué está sucediendo internamente, lo veremos paso a paso.

# Lo primero que necesitamos saber son las funciones anónimas:
# Ejemplos: Definimos una función sin darle un nombre. Es decir, no la almacenamos
# en un objeto. En otras palabras, solo usamos el lado derecho de, por ejemplo:
mi_funcion <- function(x) {length(unique(x))}

# es decir, solo usamos "function(x) length(unique(x))"
lapply(mtcars, function(x) length(unique(x)))

# Misma lógica: Solo usamos "function(x) !is.numeric(x)"
Filter(function(x) !is.numeric(x), mtcars)

# Sin embargo, si trabajas con funciones anónimas, ten cuidado con los paréntesis.
function(x) 3() # no funciona

# necesitamos poner paréntesis alrededor de la función, los argumentos y el cuerpo.
(function(x) x + 3)(10)

# Equivalente (no anónimo).
f <- function(x) x + 3
f(10)
# o
f <- function(x) {
  x + 3
} 
f(10)

# Ejemplo de funciones closure: Funciones que crean funciones (ver también arriba).

potencia <- function(exponente) {
  function(x) {
    x ^ exponente
  }
}

cuadrado <- potencia(2) # crea una función cuadrado con exponente 2
cuadrado(2)
cuadrado(4)

cubo <- potencia(3) # crea una función cubo con exponente 3
cubo(2)
cubo(4)
