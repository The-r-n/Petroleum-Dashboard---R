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

getwd()
list.files()

# Source the individual R script files
source("individual graphs/Import/Import Value/import value - 2023.R")
source("individual graphs/Import/Import Volume/import volume - 5 years.R")
source("individual graphs/Import/Import Countries/import countries.R")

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
  dashboardHeader(title = "Imports"),
  dashboardSidebar(disable = TRUE),
  dashboardBody(
    tags$head(tags$style(HTML(custom_css))), # Add custom CSS
    fluidRow(
      column(width = 6,
             box(status = "primary", width = 12,
                 plotlyOutput("importsValuePlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;")),
      column(width = 6,
             box(status = "primary", width = 12,
                 plotlyOutput("importsCountryPlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;"))
    ),
    fluidRow(
      box(status = "info", width = 12,
          div( class = "custom-text", textOutput("customText")),
          style = "background-color: #ffffff; border-radius: 10px;")  
    ),
    fluidRow(
      column(width = 12,
             box( status = "primary", width = 12,
                 plotlyOutput("importsVolumePlot", height = 480),
                 style = "background-color: #f5f5f5;"))
    
    )
  )
)

server <- function(input, output, session) {
  output$importsValuePlot <- renderPlotly({
    imports_value_by_product()
  })
  
  output$importsVolumePlot <- renderPlotly({
    imports_volume_over_time()
  })
  
  output$importsCountryPlot <- renderPlotly({
    imports_by_country()
  })
  
  # Add custom text
  output$customText <- renderText({
    "The primary reason for the increased imports of refined petroleum in Australia is the shutdown of several refineries, leaving only four in operation. These closures have significantly diminished the nation's refining capacity, as illustrated, which depicts a sharp decline over the past five years.

Further compounding the issue, the operational refinaries process a small proportion of domestic crude oil; only about a quarter of the oil refined is sourced from within Australia, as shown.

In terms of products, the refineries primarily produce Automotive Gasoline, Diesel Oil, and Aviation Fuel. The statistics for 2023 reveal that the average production of Automotive Gasoline stood at 637.92 ML, with a median production of 568.65 ML. Diesel Oil saw an average production of 132.94 ML and a median of 532.25 ML. Aviation Fuel's average production was also 132.94 ML, with the median figure at 85.6 ML."
  })
}

shinyApp(ui = ui, server = server)
