library(readxl)
library(dplyr)
library(tidyr)
library(ggplot2)
library(plotly)

# Define the function
australian_fuel_prices <- function() {
  # Load the data
  file_path <- "individual graphs/Prices/Quaterly prices/Australian Petroleum Statistics - Data Extract December 2023.xlsx"
  df <- read_excel(file_path, sheet = "Australian fuel prices")
  
  # Filter data from 2019 onwards
  df_filtered <- df %>% filter(Year >= 2019)
  
  # Create a combined 'Year_Quarter' column for plotting
  df_filtered <- df_filtered %>%
    mutate(Year_Quarter = paste(Year, Quarter, sep = "-"))
  
  # Convert data to long format for easier plotting with plotly
  df_long <- df_filtered %>%
    select(Year_Quarter, Year, `Premium unleaded petrol (95 RON) (cpl)`, `Regular unleaded petrol (91 RON) (cpl)`, `Automotive diesel (cpl)`, `Automotive LPG (cpl)`) %>%
    pivot_longer(cols = -c(Year_Quarter, Year), names_to = "Fuel_Type", values_to = "Price")
  
  # Create interactive plot
  p <- ggplot(df_long, aes(x = Year_Quarter, y = Price, color = Fuel_Type, group = Fuel_Type, text = paste("Quarter: ", Year_Quarter, "<br>Price: ", Price, "cpl"))) +
    geom_line() +
    scale_x_discrete(breaks = df_filtered %>% filter(Quarter == "Q1") %>% pull(Year_Quarter)) +
    labs(title = "Australian Fuel Prices for the last 5 Years",
         x = "Year",
         y = "Price (cpl)",
         color = "Fuel Type") +
    theme_minimal(base_size = 15) +
    theme(panel.background = element_rect(fill = "white", colour = "white"),
          plot.background = element_rect(fill = "white", colour = "white"),
          legend.position = "bottom",
          axis.text.x = element_text(angle = 0, hjust = 0.5))
  
  # Convert ggplot to plotly
  p <- ggplotly(p, tooltip = "text")
  
  # Return the interactive plot
  return(p)
}

# Call the function
australian_fuel_prices()


