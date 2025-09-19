# Load necessary libraries
library(readxl)
library(leaflet)

# Define the function
refinery_map <- function() {
  # Load the data from the Excel file
  file_path <- "individual graphs/Refinary/Refinary Map/Refinery address.xlsx"
  df <- read_excel(file_path)
  
  # Create a leaflet map
  m <- leaflet(df) %>%
    addTiles() %>%
    setView(lng = 133.7751, lat = -25.2744, zoom = 4)  # Center the map around Australia
  
  # Add markers to the map
  for (i in 1:nrow(df)) {
    color <- ifelse(df$OPERATIONALSTATUS[i] == "Operational", "green", "red")
    popup_message <- paste0(
      "Refinery Name: ", df$NAME[i], "<br>",
      "Latitude: ", df$LATITUDE[i], "<br>",
      "Longitude: ", df$LONGITUDE[i], "<br>",
      "Status: ", df$OPERATIONALSTATUS[i]
    )
    
    m <- addCircleMarkers(
      m, lng = df$LONGITUDE[i], lat = df$LATITUDE[i],
      color = color, popup = popup_message
    )
  }
  
  # Return the map
  return(m)
}

# Example of how to call the function
refinery_map()
