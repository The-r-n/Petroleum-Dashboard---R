# Load necessary libraries
library(readxl)
library(dplyr)
library(plotly)

# Define the function
indigenous_production_graph <- function() {
  # Load the Excel file
  file_path <- 'individual graphs/Refinary/Refinary Capacity/Australian Petroleum Statistics - Data Extract December 2023.xlsx'
  refinery_production_df <- read_excel(file_path, sheet = 'Refinery production')
  
  # Filter data for dates from January 2019 onwards
  refinery_production_df <- refinery_production_df %>%
    mutate(Month = as.Date(Month)) %>%
    filter(Month >= as.Date('2019-01-01'))
  
  # Calculate Indigenous input (ML)
  refinery_production_df <- refinery_production_df %>%
    mutate(`Indigenous input (ML)` = (`Percentage indigenous: Total input (%)` / 100) * `Total input (ML)`)
  
  # Calculate Non-indigenous input (ML)
  refinery_production_df <- refinery_production_df %>%
    mutate(`Non-indigenous input (ML)` = `Total input (ML)` - `Indigenous input (ML)`)
  
  # Create the plot
  fig <- plot_ly(refinery_production_df, x = ~Month, y = ~`Indigenous input (ML)`, type = 'scatter', mode = 'none', fill = 'tozeroy', name = 'Indigenous input (ML)') %>%
    add_trace(y = ~`Non-indigenous input (ML)`, fill = 'tonexty', name = 'Total input (ML)') %>%
    layout(title = 'Total Input and Indigenous Input to refineries',
           xaxis = list(title = 'Month'),
           yaxis = list(title = 'Volume (ML)'))
  
  # Add hover info
  fig <- fig %>% 
    layout(hovermode = 'x unified') %>%
    config(displayModeBar = FALSE)
  
  # Show the plot
  fig
}

# Example of how to call the function
indigenous_production_graph()
