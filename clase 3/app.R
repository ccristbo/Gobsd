# Configuración

library(tidyverse)
library(shiny)
library(DT)

# Datos
soc_data_url <- paste0(
  "https://data.cityofchicago.org/resource/6zsd-86xi.json?",
  "$where=date%20between%20'2018-01-01T00:00:00'%20and%20'",
  "2018-02-01T00:00:00'&$limit=50000"
)
cc_2018 <- jsonlite::fromJSON(soc_data_url, flatten = TRUE)
# Definir la interfaz de usuario (UI)
ui <- fluidPage(
  
  # Diseño de la página con definiciones de entradas y salidas
  sidebarLayout(
    
    # Entradas
    sidebarPanel(
      
      # Seleccionar tipo de delito
      selectInput(inputId = "type", 
                  label = "Tipo principal",
                  choices = c("ASSAULT", "BATTERY", "CRIMINAL DAMAGE", "DECEPTIVE PRACTICE", "NARCOTICS", "OTHER OFFENSE", "THEFT"), 
                  selected = "ASSAULT"),
      # Seleccionar método de suavización
      selectInput(inputId = "method", 
                  label = "Método de suavización",
                  choices = c("loess", "lm"), 
                  selected = "loess")
    ),
    
    # Salidas
    mainPanel(
      plotOutput(outputId = "scatterplot"),
      br(), br(),
      dataTableOutput(outputId = "table")
    ) 
  )
)

# Definir la función del servidor
server <- function(input, output) {
  
  # Crear un objeto de diagrama de dispersión
  output$scatterplot <- renderPlot({
    cc_2018 %>% 
      filter(as.Date(date) < "2018-04-01") %>% 
      filter(primary_type == input$type) %>% 
      group_by(date = as.Date(date)) %>% 
      summarise(total = n()) %>% 
      ggplot() +
      geom_line(aes(x = date, y = total)) +
      geom_smooth(aes(x = date, y = total), method = input$method) +
      ylim(0, 250)
  })
  
  # Crear una tabla de datos
  output$table <- renderDataTable({
    datatable(data = cc_2018 %>% select(id, date, primary_type), 
              options = list(pageLength = 5), rownames = FALSE)
  })
}

# Crear un objeto de la aplicación Shiny
shinyApp(ui = ui, server = server)
