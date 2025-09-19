# Load necessary libraries
library(readxl)
library(ggplot2)
library(dplyr)
library(lubridate)
library(plotly)

getwd()
list.files()

create_production_plot <- function() {
  prod_data <- read_excel("individual graphs/Production/5 year Production/Australian Petroleum Statistics - Data Extract December 2023.xlsx", sheet = "Petroleum production")
  recent_data <- prod_data %>%
    filter(Month >= as.Date("2019-01-01")) %>%
    mutate(Year = year(Month)) %>%
    group_by(Year) %>%
    summarize(`Crude oil & condensate (ML)` = sum(`Crude oil & condensate (ML)`, na.rm = TRUE),
              `LPG (ML)` = sum(`LPG (ML)`, na.rm = TRUE),
              Total = sum(`Crude oil & condensate (ML)`, `LPG (ML)`, na.rm = TRUE)) %>%
    ungroup()
  
  p <- ggplot(recent_data, aes(x = factor(Year), y = `Crude oil & condensate (ML)`, fill = "Crude oil & condensate")) +
    geom_bar(aes(text = paste(
      "Year: ", Year, "<br>",
      "Crude oil & condensate (ML): ", `Crude oil & condensate (ML)`, "<br>",
      "LPG (ML): ", `LPG (ML)`, "<br>",
      "Total (ML): ", Total
    )), stat = "identity") +
    geom_bar(aes(y = `LPG (ML)`, fill = "LPG"), stat = "identity") +
    labs(title = "Production of petroleum products in the last five years",
         x = "Year", y = "Volume (ML)", fill = "Product Type") +
    theme_minimal() +
    theme(
      plot.title = element_text(size = 16, hjust = 0.5), 
      axis.text.x = element_text(angle = 90, hjust = 1)
    )
  
  ggplotly(p, tooltip = "text") %>%
    layout(
      hovermode = "x",
      hoverlabel = list(bgcolor = "white", font = list(color = "black"))
    )
}
