# Load necessary libraries
library(shiny)
library(shinydashboard)
library(leaflet)
library(plotly)
library(networkD3)
library(readxl)
library(ggplot2)
library(dplyr)
library(lubridate)
library(shinythemes) # For custom themes

# Source the individual R script files
source("individual graphs/Production/Petroleum wells/petroleum_wells_map.R")
source("individual graphs/Production/Basin production/production_sankey_diagram.R")
source("individual graphs/Production/5 year Production/Production - 5 years.R")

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
#petroleumMap, #sankeyPlot, #productionPlot {
  background-color: #ffffff;
  border-radius: 10px;
  padding: 10px;
}
"

ui <- dashboardPage(
  dashboardHeader(title = "Production"),
  dashboardSidebar(disable = TRUE),
  dashboardBody(
    tags$head(tags$style(HTML(custom_css))), # Add custom CSS
    fluidRow(
      column(width = 6,
             box(title = "Offshore Petroleum Wells", status = "primary", width = 12,
                 leafletOutput("petroleumMap", height = 480),
                 style = "background-color: #ffffff; border-radius: 10px;")),
      column(width = 6,
             box(title = "Annual Production", status = "primary", width = 12,
                 selectInput("year", "Financial Year:",
                             choices = c("2017/18", "2018/19", "2019/20", "2020/21", "2021/22"),
                             selected = "2017/18"),
                 sankeyNetworkOutput("sankeyPlot", height = 400),
                 style = "background-color: #ffffff; border-radius: 10px;"))
    ),
    fluidRow(
      box(status = "info", width = 12,
          div( class = "custom-text", textOutput("customText")),
          style = "background-color: #ffffff; border-radius: 10px;")
    ),
    fluidRow(
      box(status = "primary", width = 12,
          plotlyOutput("productionPlot", height = 600),
          style = "background-color: #ffffff; border-radius: 10px;")
    )
  )
)

server <- function(input, output, session) {
  output$petroleumMap <- renderLeaflet({
    create_petroleum_wells_map()
  })
  
  output$sankeyPlot <- renderSankeyNetwork({
    create_sankey_diagram(input)
  })
  
  output$productionPlot <- renderPlotly({
    create_production_plot()
  })
  
  # Add custom text
  output$customText <- renderText({
    "The data from the Department of Climate Change, Energy, the Environment and Water (2023) indicates that 89.72% of Australia's petroleum production occurs offshore. The Browse / Carnarvon / Perth basin stands out as the most productive, contributing an average of 72.64% to the total offshore production over the past decade. In efforts to cut carbon emissions, the Australian government has been advocating for a shift towards increased gas production. This shift is reflected in the consistent decline in oil production, with LPG levels remaining steady. The peak oil production was recorded in October 2019, reaching 2040ML. However, production has since declined, hitting a low of 1205ML in June 2021. Over the last five years, the average monthly extraction has stabilized at approximately 1585ML, with a monthly deviation of about 195ML."
  })
}

shinyApp(ui = ui, server = server)
