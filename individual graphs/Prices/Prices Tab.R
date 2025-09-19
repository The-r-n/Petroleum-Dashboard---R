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
source("individual graphs/Prices/Global Prices/OECD pricing.R")
source("individual graphs/Prices/Quaterly prices/Australian Quaterly Prices.R")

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
  dashboardHeader(title = "Prices"),
  dashboardSidebar(disable = TRUE),
  dashboardBody(
    tags$head(tags$style(HTML(custom_css))), # Add custom CSS
    fluidRow(
      column(width = 12,
             box(status = "primary", width = 12,
                 plotlyOutput("australianPricesPlot", height = 480),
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
                 plotlyOutput("globalPricesPlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;"))
      
    )
  )
)

server <- function(input, output, session) {
  output$australianPricesPlot <- renderPlotly({
    australian_fuel_prices()
  })
  
  
  output$globalPricesPlot <- renderPlotly({
    oecd_fuel_price_comparison_plot()
  })
  
  # Add custom text
  output$customText <- renderText({
    "Recent trends in the global oil market are mirrored domestically, as evidenced by a sharp rise in fuel prices. This is depicted in figure, which outlines the increase in quarterly fuel prices within the domestic market. However, Australia is not alone in grappling with surging fuel costs. Citizens across all OECD nations are feeling the pinch due to elevated prices of petroleum products, particularly Petrol and Diesel. The figure below illustrates the average prices of Petrol (Automotive Gasoline) and Diesel for the year 2023."
  })
}

shinyApp(ui = ui, server = server)
