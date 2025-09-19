library(readxl)
library(dplyr)
library(plotly)

exports_value_by_product <- function() {
  exports_value <- read_excel("individual graphs/Export/Export Value/Australian Petroleum Statistics - Data Extract December 2023.xlsx", sheet = "Exports value")
  
  exports_value <- exports_value %>%
    mutate(Year = format(as.Date(Month), "%Y")) %>%
    filter(Year %in% c("2023", "2022", "2021", "2020", "2019"))
  
  summary_by_year <- exports_value %>%
    group_by(Year) %>%
    summarise(
      `Crude oil & other refinery feedstocks (A$m)` = sum(`Crude oil & other refinery feedstocks (A$m)`, na.rm = TRUE),
      `LPG (A$m)` = sum(`LPG (A$m)`, na.rm = TRUE),
      `Automotive gasoline (A$m)` = sum(`Automotive gasoline (A$m)`, na.rm = TRUE),
      `Aviation gasoline (A$m)` = sum(`Aviation gasoline (A$m)`, na.rm = TRUE),
      `Aviation turbine fuel (A$m)` = sum(`Aviation turbine fuel (A$m)`, na.rm = TRUE),
      `Kerosene (A$m)` = sum(`Kerosene (A$m)`, na.rm = TRUE),
      `Diesel oil (A$m)` = sum(`Diesel oil (A$m)`, na.rm = TRUE),
      `Fuel oil (A$m)` = sum(`Fuel oil (A$m)`, na.rm = TRUE),
      `Lubricating oils, greases & basestocks (A$m)` = sum(`Lubricating oils, greases & basestocks (A$m)`, na.rm = TRUE),
      `Bitumen (A$m)` = sum(`Bitumen (A$m)`, na.rm = TRUE),
      `Other products (A$m)` = sum(`Other products (A$m)`, na.rm = TRUE)
    )
  
  fig <- plot_ly()
  
  years <- unique(summary_by_year$Year)
  
  for (year in years) {
    year_data <- summary_by_year %>% filter(Year == year)
    fig <- fig %>%
      add_pie(data = year_data, labels = names(year_data)[2:12], values = as.numeric(year_data[2:12]), name = year, textinfo = "none", hoverinfo = "label+percent+value", domain = list(row = 0, column = 0))
  }
  
  fig <- fig %>%
    layout(
      title = "Exports Value by Product Category",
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

# Call the function to create the pie chart
exports_value_by_product()
