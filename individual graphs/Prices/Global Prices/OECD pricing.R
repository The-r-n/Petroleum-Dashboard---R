# Load necessary libraries
library(readxl)
library(dplyr)
library(tidyr)
library(ggplot2)
library(plotly)

# Define the function
oecd_fuel_price_comparison_plot <- function() {
  # Load the data
  oecd_data <- read_excel("individual graphs/Prices/Global Prices/Australian Petroleum Statistics - Data Extract December 2023.xlsx", sheet = "OECD fuel prices and taxes")
  
  # Filter data for the year 2023 and the relevant fuel types
  oecd_data_2023 <- oecd_data %>%
    filter(Year == 2023, `Fuel type` %in% c("Automotive Diesel Oil (ADO)", 
                                            "Automotive gasoline (unleaded petrol, ULP)", 
                                            "Automotive gasoline (Unleaded Premium Petrol, UPP)"))
  
  # Combine the two types of gasoline into one category
  oecd_data_2023 <- oecd_data_2023 %>%
    mutate(`Fuel type` = case_when(
      `Fuel type` %in% c("Automotive gasoline (unleaded petrol, ULP)", "Automotive gasoline (Unleaded Premium Petrol, UPP)") ~ "Automotive Gasoline",
      TRUE ~ `Fuel type`
    ))
  
  # Aggregate the data to get average prices for each fuel type per country
  oecd_aggregated <- oecd_data_2023 %>%
    group_by(Country, `Fuel type`) %>%
    summarise(
      `Average Total price (cpl)` = mean(`Total price (cpl)`, na.rm = TRUE),
      .groups = 'drop'
    )
  
  # Spread the data for the tornado chart
  oecd_wide <- oecd_aggregated %>%
    pivot_wider(names_from = `Fuel type`, values_from = `Average Total price (cpl)`) %>%
    drop_na()
  
  # Plot the tornado chart with a legend
  p <- ggplot(oecd_wide, aes(x = reorder(Country, `Automotive Diesel Oil (ADO)`))) +
    geom_bar(aes(y = `Automotive Diesel Oil (ADO)`, fill = "Diesel", text = paste("Country: ", Country, "<br>Diesel Price: ", round(`Automotive Diesel Oil (ADO)`))), stat = "identity", position = "identity") +
    geom_bar(aes(y = -`Automotive Gasoline`, fill = "Gasoline", text = paste("Country: ", Country, "<br>Gasoline Price: ", round(`Automotive Gasoline`))), stat = "identity", position = "identity") +
    scale_fill_manual(name = "Fuel Type", values = c("Diesel" = "red", "Gasoline" = "blue")) +
    coord_flip() +
    labs(x = "Country", y = "Average Total Price (cpl)",
         title = "Comparison of Fuel Prices for all OECD countries in 2023: Gasoline vs Diesel ") +
    theme_minimal() +
    scale_y_continuous(labels = abs, breaks = seq(-400, 400, 50)) +
    theme(legend.position = "bottom")
  
  # Make the plot interactive
  interactive_plot <- ggplotly(p, tooltip = "text")
  
  # Return the interactive plot
  return(interactive_plot)
}

# Call the function
oecd_fuel_price_comparison_plot()
