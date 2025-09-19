library(readxl)
library(dplyr)
library(plotly)

exports_volume_over_time <- function() {
  exports_volume_data <- read_excel("individual graphs/Export/Export Volume/Australian Petroleum Statistics - Data Extract December 2023.xlsx", sheet = "Exports volume")
  
  # Ensure 'Month' is in Date format and filter data from January 2019 onwards
  filtered_data <- exports_volume_data %>%
    mutate(Month = as.Date(Month)) %>%
    filter(Month >= as.Date("2019-01-01")) %>%
    select(Month, `Total refined petroleum products (ML)`, `Total oil exports (inc. ships' and aircraft stores) (ML)`)
  
  # Create the plot, adding the orange trace last so it appears on top
  fig <- plot_ly(filtered_data, x = ~Month) %>%
    add_trace(y = ~`Total oil exports (inc. ships' and aircraft stores) (ML)`, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = "Total oil exports (inc. ships' and aircraft stores) (ML)",
              line = list(color = 'blue'),  # Set line color to blue
              fillcolor = 'blue',  # Set fill color to blue
              text = ~paste("Month:", format(Month, "%B"), "<br>Year:", format(Month, "%Y"), "<br>Volume:", `Total oil exports (inc. ships' and aircraft stores) (ML)`),
              hoverinfo = 'text') %>%
    add_trace(y = ~`Total refined petroleum products (ML)`, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = 'Total refined petroleum products (ML)',
              line = list(color = 'orange'),  # Set line color to orange
              fillcolor = 'orange',  # Set fill color to orange
              text = ~paste("Month:", format(Month, "%B"), "<br>Year:", format(Month, "%Y"), "<br>Volume:", `Total refined petroleum products (ML)`),
              hoverinfo = 'text') %>%
    layout(title = 'Total Oil Exports and Total Refined Petroleum Products Exports (ML)',
           xaxis = list(title = 'Year', 
                        tickvals = seq.Date(from = as.Date("2019-01-01"), to = as.Date("2023-12-01"), by = "year"), 
                        tickformat = "%Y"),
           yaxis = list(title = 'Volume (ML)'))
  
  return(fig)
}

exports_volume_over_time()
