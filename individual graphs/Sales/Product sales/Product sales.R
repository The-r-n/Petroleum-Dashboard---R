# Load necessary libraries
library(leaflet)
library(ozmaps)
library(dplyr)

sales_map_plot <- function(fuelType) {
  # Load Australian state boundaries as simple features (sf)
  states_map <- ozmap_data("states")
  
  # Prepare the sales data
  sales_data <- data.frame(
    State = c("New South Wales", "Northern Territory", "Queensland", "South Australia", "Tasmania", "Victoria", "Western Australia"),
    AutomotiveGasoline = c(5011.1, 127.3, 3308.8, 1050.4, 322.1, 4422.4, 1830.6),
    DieselOil = c(7522.5, 706.4, 8268.5, 1991.7, 570.9, 5623.4, 7890.8),
    AviationTurbineFuel = c(2932.3, 167.5, 1738.0, 341.7, 0.0, 2229.0, 84.6),
    OtherProducts = c(733.1, 43.9, 1037.9, 202.0, 70.9, 955.5, 366.7)
  )
  
  # Join data
  map_data <- left_join(states_map, sales_data, by = c("NAME" = "State"))
  
  # Define color palette
  pal <- colorQuantile(palette = "YlOrRd", domain = map_data[[fuelType]], n = 5)
  
  # Create the map
  leaflet(data = map_data) %>%
    addTiles() %>%
    addPolygons(
      fillColor = ~pal(map_data[[fuelType]]),
      color = "white",
      weight = 2,
      opacity = 1,
      fillOpacity = 0.7,
      highlightOptions = highlightOptions(weight = 5, color = "#666", fillOpacity = 0.7, bringToFront = TRUE),
      label = ~paste("State:", NAME, "|| Sales:", formatC(get(fuelType), big.mark = ",", format = "f", digits = 2), "ML")
    ) %>%
    addLegend(
      position = "bottomright", 
      pal = pal, 
      values = ~map_data[[fuelType]],
      title = "Volume Sold (ML)",
      opacity = 0.7
    )
}
