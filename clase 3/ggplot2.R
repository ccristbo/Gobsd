# Cargar las librerías necesarias
library(RSocrata)
library(tidyverse)
library(lubridate)
library(ggmap)

# Obtener los datos de crímenes en Chicago usando la API de Socrata
# En este caso, se extraen datos solo de enero de 2018
soc_data_url <- paste0(
  "https://data.cityofchicago.org/resource/6zsd-86xi.json?",
  "$where=date%20between%20'2018-01-01T00:00:00'%20and%20'",
  "2018-02-01T00:00:00'&$limit=50000"
)
cc_2018 <- jsonlite::fromJSON(soc_data_url, flatten = TRUE)

#cc_2018 <- read.socrata("https://data.cityofchicago.org/resource/6zsd-86xi.json?$where=date between '2018-01-01' and '2018-01-31'")

# Preparación rápida de los datos
# Convertir la variable 'arrest' a factor
cc_2018$arrest <- as.factor(cc_2018$arrest)

# Convertir las coordenadas de latitud y longitud a valores numéricos
cc_2018$latitude <- as.numeric(cc_2018$latitude)
cc_2018$longitude <- as.numeric(cc_2018$longitude)

# Filtrar los datos para mantener solo los registros completos en columnas clave
cc_2018 <- subset(cc_2018, complete.cases(cc_2018[,c(1,13,17)]))

# Gráfico de barras para mostrar la cantidad de arrestos, coloreado por 'primary_type' (tipo de crimen)
ggplot(cc_2018) +
  geom_bar(mapping = aes(x = arrest, fill = primary_type))

# Gráficos de barras individuales agrupados por 'primary_type', utilizando facetas
ggplot(cc_2018) +
  geom_bar(mapping = aes(x = arrest)) +
  facet_wrap(~ primary_type, scale = "free", ncol = 4)

# Uso de pipes para agrupar los datos y crear un histograma de la cantidad de crímenes por 'beat' y 'arrest'
cc_2018 %>%
  group_by(beat, arrest) %>%
  summarise(total = n()) %>%
  ggplot() +
  geom_histogram(mapping = aes(x = total, fill = arrest), binwidth = 5)

# Crear gráficos de densidad para la distribución de crímenes por 'beat', agrupados por 'arrest'
cc_2018 %>%
  group_by(beat, arrest) %>%
  summarise(total = n()) %>%
  ggplot() +
  geom_density(mapping = aes(x = total, color = arrest), bw = 4)

# Gráfico de área para incidentes a lo largo del tiempo para tipos de crímenes específicos
cc_2018 %>%
  filter(primary_type %in% c("ASSAULT", "BATTERY", "NARCOTICS", "THEFT")) %>%
  mutate(d_date = date(date)) %>%
  group_by(d_date, primary_type, arrest) %>%
  summarise(total = n()) %>%
  ggplot() +
  geom_area(aes(x = d_date, y = total, fill = primary_type)) +
  facet_wrap(. ~ arrest, scale = "free")

# Preparación de datos para crear un gráfico de dispersión de asaltos y robos a nivel de comunidad
cc_sub <- 
  cc_2018 %>%
  mutate(d_assault = ifelse(primary_type == "ASSAULT", 1, 0),
         d_theft = ifelse(primary_type == "THEFT", 1, 0)) %>%
  group_by(arrest, community_area) %>%
  summarise(assault = sum(d_assault), theft = sum(d_theft))

# Gráfico de dispersión para investigar la relación entre el número de robos y asaltos por área
ggplot(cc_sub) +
  geom_point(aes(x = assault, y = theft, color = arrest), size = 2)

# Añadir una línea de suavización (regresión loess) sobre el gráfico de dispersión
ggplot(cc_sub) +
  geom_point(aes(x = assault, y = theft, shape = arrest)) +
  geom_smooth(aes(x = assault, y = theft))

# Gráfico con funciones 'stat' para más flexibilidad en la presentación de datos
ggplot(cc_sub) +
  stat_identity(aes(x = assault, y = theft, shape = arrest), geom = "point") +
  stat_smooth(aes(x = assault, y = theft), geom = "smooth")

# Añadir etiquetas y modificar la apariencia general del gráfico
ggplot(cc_sub, aes(x = assault, y = theft)) +
  geom_point() +
  geom_smooth(data = filter(cc_sub, assault <= 60)) +
  facet_wrap(. ~ arrest, scales = "free") +
  labs(x = "Número de asaltos", 
       y = "Número de robos", 
       title = "Asaltos y Robos en Comunidades de Chicago", 
       caption = "Fuente: API de Socrata") +
  theme_light()

# Crear un mapa con ggmap y mostrar los incidentes de crimen basados en su localización
register_stadiamaps(key = "01d6da35-ee09-4322-bc16-8344e18935cd")


# Definir el área del mapa utilizando las coordenadas 'bbox'
bbox <- c(left = -87.896805, bottom = 41.677015, right = -87.409286, top = 42.082936)

# Descargar el mapa usando 'get_map()' con la fuente 'stadia'
map <- get_map(location = bbox, zoom = 12, source = "stadia", maptype = "alidade_smooth")

# Mostrar el mapa y agregar los puntos de datos
ggmap(map) + 
  geom_point(data = cc_2018, aes(x = longitude, y = latitude), alpha = 0.1, color = "red", size = 1)

# Agregar una capa de densidad sobre el mapa, generando un mapa de calor
ggmap(map) + 
  stat_density2d(data = cc_2018, aes(x = longitude, y = latitude, fill = ..level.., alpha = ..level..), size = 1, bins = 40, geom = 'polygon') +
  scale_alpha(range = c(.2, .3), guide = FALSE) +
  scale_fill_gradient(low = "black", high = "red") +
  facet_wrap(~ arrest)

## References

* https://ggplot2.tidyverse.org
