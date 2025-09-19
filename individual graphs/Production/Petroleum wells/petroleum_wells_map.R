# Load necessary libraries
library(leaflet)

print(getwd())
print(list.files())

create_petroleum_wells_map <- function() {
  data <- read.csv("individual graphs/Production/Petroleum wells/PetroleumWells_Apr2024_PetroleumWells_Apr2024.csv")
  leaflet(data) %>%
    addProviderTiles(providers$CartoDB.Positron) %>%
    setView(lng = 145.465783, lat = -38.482461, zoom = 5) %>%
    addCircleMarkers(~Longitude, ~Latitude,
                     popup = ~paste("Well Name:", Well.Name, "<br>",
                                    "Latitude:", Latitude, "<br>",
                                    "Longitude:", Longitude, "<br>",
                                    "Basin:", Basin),
                     radius = 5, fillOpacity = 0.8)
}

