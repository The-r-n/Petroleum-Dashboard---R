library(ggplot2)
library(plotly)

petrol_station_plot <- function() {
  # Load the data
  petrol_data <- read.csv("individual graphs/Sales/Petrol Stations/Petrol Station data.csv")
  
  # Group data by state and count the number of petrol stations in each state
  state_counts <- as.data.frame(table(petrol_data$STATION_STATE))
  colnames(state_counts) <- c("State", "Number_of_Petrol_Stations")
  
  # Create a bar chart using ggplot2 with customized colors and background
  p <- ggplot(state_counts, aes(x = State, y = Number_of_Petrol_Stations)) +
    geom_bar(stat = "identity", fill = "brown") +
    ggtitle("Number of Petrol Stations in Each State") +
    xlab("State") +
    ylab("Number of Petrol Stations") +
    theme_minimal(base_size = 15) +
    theme(panel.background = element_rect(fill = "white", colour = "white"),
          plot.background = element_rect(fill = "white", colour = "white"))
  
  # Convert the ggplot2 plot to an interactive plotly plot
  p_interactive <- ggplotly(p, tooltip = c("State", "Number_of_Petrol_Stations"))
  
  # Return the interactive plot
  return(p_interactive)
}


petrol_station_plot()

