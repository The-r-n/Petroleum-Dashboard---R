# import_volume_5_years.R
library(readxl)
library(dplyr)
library(plotly)

imports_volume_over_time <- function() {
  imports_volume_data <- read_excel("individual graphs/Import/Import Volume/Australian Petroleum Statistics - Data Extract December 2023.xlsx", sheet = "Imports volume")
  
  filtered_data <- imports_volume_data %>%
    filter(Month >= as.Date("2019-01-01")) %>%
    select(Month, `Total oil imports (ML)`, `Total refined petroleum products (ML)`)
  
  fig <- plot_ly(filtered_data, x = ~Month) %>%
    add_trace(y = ~`Total oil imports (ML)`, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = 'Total oil imports (ML)', 
              text = ~paste("Month:", format(Month, "%B"), "<br>Year:", format(Month, "%Y"), "<br>Value:", `Total oil imports (ML)`),
              hoverinfo = 'text') %>%
    add_trace(y = ~`Total refined petroleum products (ML)`, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = 'Total refined petroleum products (ML)',
              text = ~paste("Month:", format(Month, "%B"), "<br>Year:", format(Month, "%Y"), "<br>Value:", `Total refined petroleum products (ML)`),
              hoverinfo = 'text') %>%
    layout(title = 'Total Oil Imports and Total Refined Petroleum Products Imports (ML)',
           xaxis = list(title = 'Year', 
                        tickvals = seq.Date(from = as.Date("2019-01-01"), to = as.Date("2023-12-01"), by = "year"), 
                        tickformat = "%Y"),
           yaxis = list(title = 'Volume (ML)'))
  
  return(fig)
}
