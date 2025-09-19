library(readxl)
library(ggplot2)
library(dplyr)
library(tidyr)
library(lubridate)
library(plotly)

volume_sales_plot <- function() {
  # Load the data from a specific sheet
  data <- read_excel("individual graphs/Sales/Volume Sales/Australian Petroleum Statistics - Data Extract December 2023.xlsx", sheet = "Sales of products")
  
  # Convert 'Month' column to date format
  data$Month <- as.Date(data$Month)
  
  # Determine the most recent date
  latest_date <- max(data$Month, na.rm = TRUE)
  
  # Create a date for 5 years ago from the latest date
  # Adjusted to start from January 2019
  start_date <- as.Date("2019-01-01")
  
  # Filter the data for the last 5 years from January 2019
  data_recent <- data %>%
    filter(Month >= start_date & Month <= latest_date)
  
  # Convert any character columns to numeric, replacing non-numeric characters
  data_recent <- data_recent %>%
    mutate(across(where(is.character), ~na_if(.x, "n.a"))) %>%
    mutate(across(where(is.character), readr::parse_number))
  
  # Select relevant columns
  data_recent <- data_recent %>%
    select(Month, `Automotive gasoline total (ML)`, `Diesel oil: total (ML)`, 
           `Aviation turbine fuel total (ML)`, `Other products (ML)`)
  
  # Pivot the data from wide to long format
  data_long <- data_recent %>%
    pivot_longer(cols = starts_with(c("Automotive gasoline total", "Diesel oil: total", 
                                      "Aviation turbine fuel total", "Other products")),
                 names_to = "Product",
                 values_to = "Volume")
  
  # Create the stacked area chart with points overlaid
  p <- ggplot(data_long, aes(x = Month, y = Volume, fill = Product, group = Product, text = paste(
    "Month: ", Month, "<br>",
    "Product: ", Product, "<br>",
    "Volume (ML): ", Volume
  ))) +
    geom_area(position = "stack", alpha = 0.5) +
    scale_fill_manual(values = c("Automotive gasoline total (ML)" = "blue", 
                                 "Diesel oil: total (ML)" = "red",
                                 "Aviation turbine fuel total (ML)" = "green",
                                 "Other products (ML)" = "purple")) +
    scale_x_date(date_breaks = "1 year", date_labels = "%Y") + # Include all years
    labs(title = "Sales of Products Over the Last 5 Years",
         x = "Year",
         y = "Volume (ML)",
         fill = "Product Type") +
    theme_minimal() +
    theme(legend.position = "bottom",
          axis.text.x = element_text(angle = 90, vjust = 0.5, hjust=1)) # Rotate x-axis labels for readability
  
  # Convert ggplot object to plotly object
  p_interactive <- ggplotly(p, tooltip = "text") %>%
    layout(
      hovermode = "x",
      hoverlabel = list(bgcolor = "white", font = list(color = "black"))
    )
  
  # Print the interactive plot
  print(p_interactive)
}

volume_sales_plot()








