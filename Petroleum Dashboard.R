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
library(shinythemes)
library(ozmaps)

# Source the individual R script files
# Production tab scripts
source("individual graphs/Production/Petroleum wells/petroleum_wells_map.R")
source("individual graphs/Production/Basin production/production_sankey_diagram.R")
source("individual graphs/Production/5 year Production/Production - 5 years.R")

# Import tab scripts
source("individual graphs/Import/Import Value/import value - 2023.R")
source("individual graphs/Import/Import Volume/import volume - 5 years.R")
source("individual graphs/Import/Import Countries/import countries.R")

# Refinery tab scripts
source("individual graphs/Refinary/Refinary Map/Refinary Map.R")
source("individual graphs/Refinary/Refinary Capacity/Refinary Capacity.R")
source("individual graphs/Refinary/Refinary Capacity/Indigenous Production.R")
source("individual graphs/Refinary/Refinary Composition/Refinary Composition.R")

# Sales tab scripts
source("individual graphs/Sales/Petrol Stations/Petrol Stations.R")
source("individual graphs/Sales/Product sales/Product sales.R")
source("individual graphs/Sales/Volume Sales/Volume sales of product - 5 years.R")

# Export tab scripts
source("individual graphs/Export/Export Value/Export value - 2023.R")
source("individual graphs/Export/Export Volume/Export volume - 5 years.R")
source("individual graphs/Export/Export Countries/Export countries.R")

# Prices tab scripts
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
#petroleumMap, #sankeyPlot, #productionPlot, #importsValuePlot, #importsCountryPlot, 
#importsVolumePlot, #refineryMapPlot, #refineryCompositionPlot, #refineryCapacityPlot, 
#indigenousProductionPlot, #petrolStationsPlot, #salesMapPlot, #volumeSalesPlot, 
#exportsValuePlot, #exportsCountryPlot, #exportsVolumePlot, #australianPricesPlot, 
#globalPricesPlot {
  background-color: #ffffff;
  border-radius: 10px;
  padding: 10px;
}
"

# Define the UI for the application
ui <- dashboardPage(
  dashboardHeader(title = "Petroleum Dashboard"),
  dashboardSidebar(
    sidebarMenu(
      menuItem("Production", tabName = "production", icon = icon("oil-can")),
      menuItem("Imports", tabName = "imports", icon = icon("truck-loading")),
      menuItem("Refineries", tabName = "refineries", icon = icon("industry")),
      menuItem("Sales", tabName = "sales", icon = icon("gas-pump")),
      menuItem("Exports", tabName = "exports", icon = icon("ship")),
      menuItem("Prices", tabName = "prices", icon = icon("dollar-sign"))
    )
  ),
  dashboardBody(
    tags$head(tags$style(HTML(custom_css))), # Add custom CSS
    tabItems(
      # Production tab
      tabItem(tabName = "production",
              fluidPage(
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
                      div(class = "custom-text", textOutput("productionCustomText")),
                      style = "background-color: #ffffff; border-radius: 10px;")
                ),
                fluidRow(
                  box(status = "primary", width = 12,
                      plotlyOutput("productionPlot", height = 600),
                      style = "background-color: #ffffff; border-radius: 10px;")
                )
              )),
      # Imports tab
      tabItem(tabName = "imports",
              fluidPage(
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
                      div(class = "custom-text", textOutput("importsCustomText")),
                      style = "background-color: #ffffff; border-radius: 10px;")  
                ),
                fluidRow(
                  column(width = 12,
                         box(status = "primary", width = 12,
                             plotlyOutput("importsVolumePlot", height = 480),
                             style = "background-color: #f5f5f5;"))
                )
              )),
      # Refineries tab
      tabItem(tabName = "refineries",
              fluidPage(
                fluidRow(
                  column(width = 6,
                         box(status = "primary", width = 12,
                             leafletOutput("refineryMapPlot", height = 480),
                             style = "background-color: #ffffff; border-radius: 10px;")),
                  column(width = 6,
                         box(status = "primary", solidHeader = TRUE, width = 12,
                             plotlyOutput("refineryCompositionPlot", height = 480),
                             style = "background-color: #ffffff; border-radius: 10px;"))
                ),
                fluidRow(
                  column(width = 12,
                         box(status = "primary", width = 12,
                             plotlyOutput("refineryCapacityPlot", height = 480),
                             style = "background-color: #ffffff; border-radius: 10px;"))
                ),
                fluidRow(
                  box(status = "info", width = 12,
                      div(class = "custom-text", textOutput("refineryCustomText")),
                      style = "background-color: #ffffff; border-radius: 10px;")  
                ),
                fluidRow(
                  column(width = 12,
                         box(status = "primary", width = 12,
                             plotlyOutput("indigenousProductionPlot", height = 480),
                             style = "background-color: #ffffff; border-radius: 10px;"))
                )
              )),
      # Sales tab
      tabItem(tabName = "sales",
              fluidPage(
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
                      div(class = "custom-text", textOutput("salesCustomText")),
                      style = "background-color: #ffffff; border-radius: 10px;")  
                ),
                fluidRow(
                  column(width = 12,
                         box(status = "primary", width = 12,
                             plotlyOutput("volumeSalesPlot", height = 480),
                             style = "background-color: #ffffff; border-radius: 10px;"))
                )
              )),
      # Exports tab
      tabItem(tabName = "exports",
              fluidPage(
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
                      div(class = "custom-text", textOutput("exportsCustomText")),
                      style = "background-color: #ffffff; border-radius: 10px;")  
                ),
                fluidRow(
                  column(width = 12,
                         box(status = "primary", width = 12,
                             plotlyOutput("exportsVolumePlot", height = 480),
                             style = "background-color: #ffffff; border-radius: 10px;"))
                )
              )),
      # Prices tab
      tabItem(tabName = "prices",
              fluidPage(
                fluidRow(
                  column(width = 12,
                         box(status = "primary", width = 12,
                             plotlyOutput("australianPricesPlot", height = 480),
                             style = "background-color: #ffffff; border-radius: 10px;"))
                ),
                fluidRow(
                  box(status = "info", width = 12,
                      div(class = "custom-text", textOutput("pricesCustomText")),
                      style = "background-color: #ffffff; border-radius: 10px;")  
                ),
                fluidRow(
                  column(width = 12,
                         box(status = "primary", width = 12,
                             plotlyOutput("globalPricesPlot", height = 480),
                             style = "background-color: #ffffff; border-radius: 10px;"))
                )
              ))
    )
  )
)

# Define the server logic for the application
server <- function(input, output, session) {
  # Production Tab: Create and render the petroleum wells map
  output$petroleumMap <- renderLeaflet({
    create_petroleum_wells_map()
  })
  
  # Production Tab: Create and render the Sankey diagram
  output$sankeyPlot <- renderSankeyNetwork({
    create_sankey_diagram(input)
  })
  
  # Production Tab: Create and render the production plot
  output$productionPlot <- renderPlotly({
    create_production_plot()
  })
  
  # Production Tab: Render custom text
  output$productionCustomText <- renderText({
    "The data from the Department of Climate Change, Energy, the Environment and Water (2023) indicates that 89.72% of Australia's petroleum production occurs offshore. The Browse / Carnarvon / Perth basin stands out as the most productive, contributing an average of 72.64% to the total offshore production over the past decade. In efforts to cut carbon emissions, the Australian government has been advocating for a shift towards increased gas production. This shift is reflected in the consistent decline in oil production, with LPG levels remaining steady. The peak oil production was recorded in October 2019, reaching 2040ML. However, production has since declined, hitting a low of 1205ML in June 2021. Over the last five years, the average monthly extraction has stabilized at approximately 1585ML, with a monthly deviation of about 195ML."
  })
  
  # Imports Tab: Create and render the imports value plot
  output$importsValuePlot <- renderPlotly({
    imports_value_by_product()
  })
  
  # Imports Tab: Create and render the imports volume plot
  output$importsVolumePlot <- renderPlotly({
    imports_volume_over_time()
  })
  
  # Imports Tab: Create and render the imports by country plot
  output$importsCountryPlot <- renderPlotly({
    imports_by_country()
  })
  
  # Imports Tab: Render custom text
  output$importsCustomText <- renderText({
    "The primary reason for the increased imports of refined petroleum in Australia is the shutdown of several refineries, leaving only four in operation. These closures have significantly diminished the nation's refining capacity, as illustrated, which depicts a sharp decline over the past five years.

    Further compounding the issue, the operational refineries process a small proportion of domestic crude oil; only about a quarter of the oil refined is sourced from within Australia, as shown.

    In terms of products, the refineries primarily produce Automotive Gasoline, Diesel Oil, and Aviation Fuel. The statistics for 2023 reveal that the average production of Automotive Gasoline stood at 637.92 ML, with a median production of 568.65 ML. Diesel Oil saw an average production of 132.94 ML and a median of 532.25 ML. Aviation Fuel's average production was also 132.94 ML, with the median figure at 85.6 ML."
  })
  
  # Refineries Tab: Create and render the refinery map
  output$refineryMapPlot <- renderLeaflet({
    refinery_map()
  })
  
  # Refineries Tab: Create and render the refinery composition plot
  output$refineryCompositionPlot <- renderPlotly({
    refinery_production_pie_chart()
  })
  
  # Refineries Tab: Create and render the refinery capacity plot
  output$refineryCapacityPlot <- renderPlotly({
    refinery_capacity_graph()
  })
  
  # Refineries Tab: Create and render the indigenous production plot
  output$indigenousProductionPlot <- renderPlotly({
    indigenous_production_graph()
  })
  
  # Refineries Tab: Render custom text
  output$refineryCustomText <- renderText({
    "The surge in refined petroleum imports in Australia is attributed to the closure of several refineries, leaving only four currently operational. This reduction depicts a marked decline in refining capacity over the last five years.

    This contraction in refining capabilities is also evident from the low proportion of domestically extracted crude oil being processed in the remaining facilities—just a quarter of the total oil refined comes from within Australia.

    In terms of output, the primary products from these refineries are Automotive Gasoline, Diesel Oil, and Aviation Fuel. The data from 2023 shows that the average production of Automotive Gasoline was 637.92 ML, with a median of 568.65 ML. Diesel Oil's average production was 132.94 ML, with a median significantly higher at 532.25 ML. Aviation Fuel had an average production of 132.94 ML and a median production of 85.6 ML."
  })
  
  # Sales Tab: Create and render the petrol stations plot
  output$petrolStationsPlot <- renderPlotly({
    petrol_station_plot()
  })
  
  # Sales Tab: Create and render the sales map plot based on selected fuel type
  output$salesMapPlot <- renderLeaflet({
    sales_map_plot(input$fuelType)
  })
  
  # Sales Tab: Create and render the volume sales plot
  output$volumeSalesPlot <- renderPlotly({
    volume_sales_plot()
  })
  
  # Sales Tab: Render custom text
  output$salesCustomText <- renderText({
    "Petroleum products are typically sold to consumers at petrol stations, whereas aviation fuel is supplied directly to airports and smaller airfields.

    Victoria has the highest concentration of petrol stations, with approximately 0.00482 stations per square kilometer, followed by Tasmania with 0.00323 stations per square kilometer. The Northern Territory has the sparsest distribution, with just 0.00006 stations per square kilometer.

    Data from 2023 reveals the sales volumes for various petroleum products by state, including petrol, diesel, aviation fuel, and other petroleum products. The monthly consumption data from January 2019 shows steady trends with typical fluctuations for different products. For example, consumption of automotive gasoline has fluctuated between 1,371.1 megaliters (ML) and 1,506.9 ML, and diesel oil usage has ranged from 2,241.6 ML to 2,621.4 ML. Consumption of aviation turbine fuel has varied between 725.2 ML and 832.0 ML, and other petroleum products have ranged from 67.4 ML to 89.2 ML over the same timeframe.

    In 2023, the highest consumption levels were observed in December for most products: automotive gasoline peaked at 1,439.7 ML, diesel oil at 2,897.4 ML, and aviation turbine fuel at 793.4 ML. The consumption of other petroleum products reached its highest at 82.0 ML in May. The lowest consumption figures for the year showed a decrease, with automotive gasoline at 1,265.5 ML in January, diesel oil at 2,486.0 ML in January, aviation turbine fuel at 599.0 ML in February, and other products at 43.8 ML in September."
  })
  
  # Exports Tab: Create and render the exports value plot
  output$exportsValuePlot <- renderPlotly({
    exports_value_by_product()
  })
  
  # Exports Tab: Create and render the exports volume plot
  output$exportsVolumePlot <- renderPlotly({
    exports_volume_over_time()
  })
  
  # Exports Tab: Create and render the exports by country plot
  output$exportsCountryPlot <- renderPlotly({
    exports_by_country()
  })
  
  # Exports Tab: Render custom text
  output$exportsCustomText <- renderText({
    "Despite rising oil imports and a significant reduction in refining capacity, the export levels of both crude oil and refined petroleum products from Australia have remained stable. Before 2019, the average export volume of total oil was about 1,731.79 ML. This figure rose to approximately 2,006.65 ML after 2019. The peak export volume occurred in August 2020, reaching 2,886.8 ML, while the lowest was in July 2022, with 1,355.1 ML. Post-2019, refined petroleum products made up about 22.79% of total oil exports.

    In 2023, oil exports generated A$17,582 million in revenue for the Australian government. However, when comparing the costs of imports to export revenues for the same year, there was a net loss of A$37,174 million, or approximately 67.89%.

    Similar to imports, Australia primarily exports oil to nearby countries, with East Asian nations such as Singapore, China, and South Korea being the principal buyers, as highlighted in the export charts."
  })
  
  # Prices Tab: Create and render the Australian fuel prices plot
  output$australianPricesPlot <- renderPlotly({
    australian_fuel_prices()
  })
  
  # Prices Tab: Create and render the global fuel prices comparison plot
  output$globalPricesPlot <- renderPlotly({
    oecd_fuel_price_comparison_plot()
  })
  
  # Prices Tab: Render custom text
  output$pricesCustomText <- renderText({
    "Recent trends in the global oil market are mirrored domestically, as evidenced by a sharp rise in fuel prices. This is depicted in figure, which outlines the increase in quarterly fuel prices within the domestic market. However, Australia is not alone in grappling with surging fuel costs. Citizens across all OECD nations are feeling the pinch due to elevated prices of petroleum products, particularly Petrol and Diesel. The figure below illustrates the average prices of Petrol (Automotive Gasoline) and Diesel for the year 2023."
  })
}

# Run the application
shinyApp(ui = ui, server = server)
