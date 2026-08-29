# Fundamentos de Computación y Visualización de Datos

# Configuración
if (!requireNamespace("jsonlite", quietly = TRUE)) install.packages("jsonlite", repos = "https://cloud.r-project.org")
if (!requireNamespace("tidyverse", quietly = TRUE)) install.packages("tidyverse", repos = "https://cloud.r-project.org")
if (!requireNamespace("lubridate", quietly = TRUE)) install.packages("lubridate", repos = "https://cloud.r-project.org")

library(jsonlite)
library(tidyverse)
library(lubridate)

# Datos
# En este cuaderno, usamos datos de crímenes de la Ciudad de Cincinnati, desde enero hasta abril de 2020.
# "Los incidentes son los registros de crímenes reportados, recopilados por una agencia para su gestión."
# Fuente: https://dev.socrata.com/foundry/data.cincinnati-oh.gov/k59e-2pvf

url_cincinnati <- paste0(
  "https://data.cincinnati-oh.gov/resource/k59e-2pvf.json",
  "?%24where=date_reported%20between%20%272020-01-01%27%20and%20%272020-04-15%27",
  "&%24limit=50000"
)

# Usa RSocrata si está disponible; si no, usa jsonlite.
cincinnati <- if (requireNamespace("RSocrata", quietly = TRUE)) {
  RSocrata::read.socrata(url_cincinnati)
} else {
  message("RSocrata no disponible; usando jsonlite::fromJSON")
  jsonlite::fromJSON(url_cincinnati, flatten = TRUE)
}

# Preparación y descripción general de los datos.
cincinnati$datetime <- as.POSIXct(
  cincinnati$date_reported,
  format = "%Y-%m-%dT%H:%M:%OS",
  tz = "UTC"
)
cincinnati$date <- date(cincinnati$datetime)
cincinnati$hourofday <- as.integer(substr(stringr::str_pad(cincinnati$hour_from, 4, pad = "0"), 1, 2))
names(cincinnati)

# ggplot

# La primera tarea es crear un gráfico de barras básico para `offense` (delito) 
# para obtener una idea de la prevalencia de diferentes tipos de crímenes.
# Podría ser útil voltear el gráfico para que las etiquetas sean más legibles.

# (Tu código aquí)

# Calcula el número total de delitos agrupados por `dst` y `offense`. 
# Intenta crear diagramas de caja (boxplots) para cada `offense` que visualicen la distribución del número total de crímenes.
# Nuevamente, voltea el gráfico para que las etiquetas sean más legibles.

# (Tu código aquí)

# Crea un gráfico que visualice el número total de delitos cometidos a lo largo de las horas del día (`hourofday`).
# Dibuja líneas separadas para cada `dayofweek` (día de la semana).
# (Nota: https://ggplot2.tidyverse.org/reference/aes_group_order.html)

# (Tu código aquí)

# Enfócate solo en los dos tipos de crímenes más comunes.
# Visualiza el número total de delitos para estos tipos de crímenes a lo largo de las horas del día (`hourofday`),
# separado para cada `dayofweek`. Encuentra una buena manera de visualizar las tendencias del crimen 
# con una variable de agrupación adicional.

# (Tu código aquí)

# Nuevamente, grafica el número total de crímenes a lo largo de las horas del día (`hourofday`),
# pero esta vez queremos tener un gráfico separado para cada combinación de `offense` 
# (`THEFT` y `CRIMINAL DAMAGING/ENDANGERING`) y `dayofweek`.
# Añade una capa adicional de tu elección a cada gráfico individual que use otro `geom` (con los mismos datos).

# (Tu código aquí)

# Intenta crear un mapa de calor (no un mapa geográfico) que visualice el número total de crímenes 
# por hora del día (`hourofday`) y día de la semana (`dayofweek`).
# Revisa la documentación de `ggplot()` para averiguar qué `geom_function` se puede usar para esta tarea.

# (Tu código aquí)

# Amplía tu mapa de calor añadiendo más información. 
# Esto podría ser, por ejemplo, una capa `geom_text` que imprima el número total de crímenes en cada celda del mapa de calor.

# (Tu código aquí)

# Basándote en los ejemplos anteriores, crea dos mapas de calor separados para `THEFT` y 
# `CRIMINAL DAMAGING/ENDANGERING` usando facetas (`faceting`).

# (Tu código aquí)

# Finalmente, construye un gráfico que visualice la tendencia de crímenes 
# o el número total de delitos durante todo el rango de tiempo de nuestros datos.
# Añade cualquier capa, estética o faceta que te parezca útil.

# (Tu código aquí)

