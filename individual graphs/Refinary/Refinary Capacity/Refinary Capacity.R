library(readxl)
library(ggplot2)
library(plotly)
library(dplyr)

# Define the function
refinery_capacity_graph <- function() {
  # Load the data from the Excel file
  file_path <- "individual graphs/Refinary/Refinary Capacity/Australian Petroleum Statistics - Data Extract December 2023.xlsx"
  df <- read_excel(file_path, sheet = "Refinery production")
  
  # Extract the year from the Month column
  df <- df %>% mutate(Year = as.numeric(format(as.Date(Month), "%Y")))
  
  # Filter the data for the years 2019 to 2023
  df_filtered <- df %>% filter(Year %in% c(2019, 2020, 2021, 2022, 2023))
  
  # Summarize the total output by year
  df_summary <- df_filtered %>% group_by(Year) %>% summarize(`Total output (ML)` = sum(`Total output (ML)`))
  
  # Create a ggplot line graph
  p <- ggplot(df_summary, aes(x = Year, y = `Total output (ML)`)) +
    geom_line() +
    geom_point() +
    labs(title = "Total Refinery Output (ML)", x = "Year", y = "Total Output (ML)") +
    theme_minimal(base_size = 15) +
    theme(
      plot.background = element_rect(fill = "white", color = NA),
      panel.background = element_rect(fill = "white", color = NA)
    )
  
  # Convert the ggplot graph to a plotly graph
  p_plotly <- ggplotly(p, tooltip = c("x", "y"))
  
  # Display the plotly graph
  p_plotly
}

# Example of how to call the function
refinery_capacity_graph()
