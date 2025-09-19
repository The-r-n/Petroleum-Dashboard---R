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
source("individual graphs/Refinary/Refinary Map/Refinary Map.R")
source("individual graphs/Refinary/Refinary Capacity/Refinary Capacity.R")
source("individual graphs/Refinary/Refinary Capacity/Indigenous Production.R")
source("individual graphs/Refinary/Refinary Composition/Refinary Composition.R")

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
  dashboardHeader(title = "Refeneries"),
  dashboardSidebar(disable = TRUE),
  dashboardBody(
    tags$head(tags$style(HTML(custom_css))), # Add custom CSS
    fluidRow(
      column(width = 6,
             box(status = "primary", width = 12,
                 leafletOutput("refinaryMapPlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;")),
      column(width = 6,
             box(status = "primary", solidHeader = TRUE, width = 12,
                 plotlyOutput("refinaryCompositionPlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;"))
    ),
    fluidRow(
      column(width = 12,
             box(status = "primary", width = 12,
                 plotlyOutput("refinaryCapacityPlot", height = 480),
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
                 plotlyOutput("indigenousProductionPlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;"))
      
    )
  )
)

server <- function(input, output, session) {
  output$refinaryMapPlot <- renderLeaflet({
    refinery_map()
  })
  
  output$refinaryCompositionPlot <- renderPlotly({
    refinery_production_pie_chart()
  })
  
  output$refinaryCapacityPlot <- renderPlotly({
    refinery_capacity_graph()
  })
  
  output$indigenousProductionPlot <- renderPlotly({
    indigenous_production_graph ()
  })
  
  # Add custom text
  output$customText <- renderText({
    "The surge in refined petroleum imports in Australia is attributed to the closure of several refineries, leaving only four currently operational. This reduction depicts a marked decline in refining capacity over the last five years.

This contraction in refining capabilities is also evident from the low proportion of domestically extracted crude oil being processed in the remaining facilities—just a quarter of the total oil refined comes from within Australia.

In terms of output, the primary products from these refineries are Automotive Gasoline, Diesel Oil, and Aviation Fuel. The data from 2023 shows that the average production of Automotive Gasoline was 637.92 ML, with a median of 568.65 ML. Diesel Oil's average production was 132.94 ML, with a median significantly higher at 532.25 ML. Aviation Fuel had an average production of 132.94 ML and a median production of 85.6 ML."
  })
}

shinyApp(ui = ui, server = server)
