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

getwd()
list.files()

# Source the individual R script files
source("individual graphs/Export/Export Value/Export value - 2023.R")
source("individual graphs/Export/Export Volume/Export volume - 5 years.R")
source("individual graphs/Export/Export Countries/Export countries.R")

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
  dashboardHeader(title = "Exports"),
  dashboardSidebar(disable = TRUE),
  dashboardBody(
    tags$head(tags$style(HTML(custom_css))), # Add custom CSS
    fluidRow(
      column(width = 6,
             box(status = "primary", width = 12,
                 plotlyOutput("exportsValuePlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;")),
      column(width = 6,
             box(status = "primary", width = 12,
                 plotlyOutput("exportsCountryPlot", height = 480),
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
                 plotlyOutput("exportsVolumePlot", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;"))
    
    )
  )
)

server <- function(input, output, session) {
  output$exportsValuePlot <- renderPlotly({
    exports_value_by_product()
  })
  
  output$exportsVolumePlot <- renderPlotly({
    exports_volume_over_time()
  })
  
  output$exportsCountryPlot <- renderPlotly({
    exports_by_country()
  })
  
  # Add custom text
  output$customText <- renderText({
    "Despite rising oil imports and a significant reduction in refining capacity, the export levels of both crude oil and refined petroleum products from Australia have remained stable. Before 2019, the average export volume of total oil was about 1,731.79 ML. This figure rose to approximately 2,006.65 ML after 2019. The peak export volume occurred in August 2020, reaching 2,886.8 ML, while the lowest was in July 2022, with 1,355.1 ML. Post-2019, refined petroleum products made up about 22.79% of total oil exports.

In 2023, oil exports generated A$17,582 million in revenue for the Australian government. However, when comparing the costs of imports to export revenues for the same year, there was a net loss of A$37,174 million, or approximately 67.89%.

Similar to imports, Australia primarily exports oil to nearby countries, with East Asian nations such as Singapore, China, and South Korea being the principal buyers, as highlighted in the export charts."
  })
}

shinyApp(ui = ui, server = server)
