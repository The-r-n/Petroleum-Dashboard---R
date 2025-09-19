# Load necessary libraries
library(readxl)
library(dplyr)
library(plotly)

# Define the function
refinery_production_pie_chart <- function() {
  # Load the Excel file
  file_path <- "individual graphs/Refinary/Refinary Composition/Australian Petroleum Statistics - Data Extract December 2023.xlsx"
  df_refinery_production <- read_excel(file_path, sheet = "Refinery production")
  
  # Convert Month to Date and extract the Year
  df_refinery_production <- df_refinery_production %>%
    mutate(Month = as.Date(Month)) %>%
    mutate(Year = format(Month, "%Y"))
  
  # Filter the dataframe for the required years
  df_filtered <- df_refinery_production %>%
    filter(Year %in% c("2023", "2022", "2021", "2020", "2019"))
  
  # Group by year and sum the relevant columns
  summary_by_year <- df_filtered %>%
    group_by(Year) %>%
    summarise(
      `LPG (ML)` = sum(`LPG (ML)`, na.rm = TRUE),
      `Automotive gasoline (ML)` = sum(`Automotive gasoline (ML)`, na.rm = TRUE),
      `Aviation turbine fuel (ML)` = sum(`Aviation turbine fuel (ML)`, na.rm = TRUE),
      `Diesel oil (ML)` = sum(`Diesel oil (ML)`, na.rm = TRUE),
      `Fuel oil (ML)` = sum(`Fuel oil (ML)`, na.rm = TRUE),
      `Other products (ML)` = sum(`Other products (ML)`, na.rm = TRUE)
    )
  
  fig <- plot_ly()
  
  years <- unique(summary_by_year$Year)
  
  for (year in years) {
    year_data <- summary_by_year %>% filter(Year == year)
    fig <- fig %>%
      add_pie(data = year_data, labels = names(year_data)[2:7], values = as.numeric(year_data[2:7]), name = year, textinfo = "none", hoverinfo = "label+percent+value", domain = list(row = 0, column = 0))
  }
  
  fig <- fig %>%
    layout(
      title = "Refinery Production",
      updatemenus = list(
        list(
          active = 0,
          buttons = lapply(1:length(years), function(i) {
            list(
              label = years[i],
              method = "update",
              args = list(list(visible = sapply(1:length(years), function(j) j == i)))
            )
          }),
          y = 0.85,
          x = 0.1,
          xanchor = "right",
          yanchor = "top",
          pad = list(t = 20)
        )
      ),
      showlegend = TRUE
    ) %>%
    layout(
      annotations = list(
        list(
          x = 0,
          y = 0.85,
          text = "Year:",
          showarrow = FALSE,
          xref = 'paper',
          yref = 'paper'
        )
      )
    )
  
  return(fig)
}

# Call the function to create the chart
refinery_production_pie_chart()
