# Save this as `app.R`
library(shiny)
library(shinydashboard)
library(leaflet)
library(plotly)
library(networkD3)
library(readxl)
library(ggplot2)
library(dplyr)
library(lubridate)
library(shinythemes)
library(ozmaps)

getwd()
# List files to confirm
print(list.files())

# Source the individual R script files
source("individual graphs/Sales/Petrol Stations/Petrol Stations.R")
source("individual graphs/Sales/Product sales/Product sales.R")
source("individual graphs/Sales/Volume Sales/Volume sales of product - 5 years.R")

# Custom CSS for styling
custom_css <- "
body, .content-wrapper, .right-side {
  background-color: #f0f2f5;
}
.box {
  border: none;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  background-color: #ffffff;
  border-radius: 10px;
}
.dashboard-header {
  text-align: center;
  font-size: 24px;
  font-weight: bold;
  margin-bottom: 20px;
}
.custom-text {
  font-size: 16px;
  line-height: 1.5;
  text-align: justify;
}
"

ui <- dashboardPage(
  dashboardHeader(title = "Sales"),
  dashboardSidebar(disable = TRUE),
  dashboardBody(
    tags$head(tags$style(HTML(custom_css))), # Add custom CSS
    fluidRow(
      column(width = 6,
             box(status = "primary", width = 12,
                 plotlyOutput("petrolStationsPlot", height = 550),
                 style = "background-color: #ffffff; border-radius: 10px;")),
      column(width = 6,
             box(status = "primary", width = 12,
                 selectInput("fuelType", "Choose Fuel Type:",
                             choices = c("Automotive Gasoline" = "AutomotiveGasoline",
                                         "Diesel Oil" = "DieselOil",
                                         "Aviation Turbine Fuel" = "AviationTurbineFuel",
                                         "Other Products" = "OtherProducts")),
                 leafletOutput("salesMapPlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;"))
    ),
    fluidRow(
      box(status = "info", width = 12,
          div(class = "custom-text", textOutput("customText")),
          style = "background-color: #ffffff; border-radius: 10px;")  
    ),
    fluidRow(
      column(width = 12,
             box(status = "primary", width = 12,
                 plotlyOutput("volumeSalesPlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;"))
      
    )
  )
)

server <- function(input, output, session) {
  output$petrolStationsPlot <- renderPlotly({
    petrol_station_plot()
  })
  
  output$salesMapPlot <- renderLeaflet({
    sales_map_plot(input$fuelType)
  })
  
  output$volumeSalesPlot <- renderPlotly({
    volume_sales_plot()
  })
  
  # Add custom text
  output$customText <- renderText({
    "Petroleum products are typically sold to consumers at petrol stations, whereas aviation fuel is supplied directly to airports and smaller airfields.

    Victoria has the highest concentration of petrol stations, with approximately 0.00482 stations per square kilometer, followed by Tasmania with 0.00323 stations per square kilometer. The Northern Territory has the sparsest distribution, with just 0.00006 stations per square kilometer.

    Data from 2023 reveals the sales volumes for various petroleum products by state, including petrol, diesel, aviation fuel, and other petroleum products. The monthly consumption data from January 2019 shows steady trends with typical fluctuations for different products. For example, consumption of automotive gasoline has fluctuated between 1,371.1 megaliters (ML) and 1,506.9 ML, and diesel oil usage has ranged from 2,241.6 ML to 2,621.4 ML. Consumption of aviation turbine fuel has varied between 725.2 ML and 832.0 ML, and other petroleum products have ranged from 67.4 ML to 89.2 ML over the same timeframe.

    In 2023, the highest consumption levels were observed in December for most products: automotive gasoline peaked at 1,439.7 ML, diesel oil at 2,897.4 ML, and aviation turbine fuel at 793.4 ML. The consumption of other petroleum products reached its highest at 82.0 ML in May. The lowest consumption figures for the year showed a decrease, with automotive gasoline at 1,265.5 ML in January, diesel oil at 2,486.0 ML in January, aviation turbine fuel at 599.0 ML in February, and other products at 43.8 ML in September."
  })
}

shinyApp(ui = ui, server = server)
