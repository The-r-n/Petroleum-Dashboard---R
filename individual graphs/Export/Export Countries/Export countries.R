library(treemap)
library(plotly)
library(readxl)
library(dplyr)

exports_by_country <- function() {
  exports_data <- read_excel("individual graphs/Export/Export Countries/Combined_Exports_2023.xlsx")
  
  # Convert columns to numeric as they might be read as character from Excel
  exports_data$`Total oil exports (inc. ships' and aircraft stores) (A$m)` <- as.numeric(as.character(exports_data$`Total oil exports (inc. ships' and aircraft stores) (A$m)`))
  exports_data$`Total oil exports (inc. ships' and aircraft stores) (ML)` <- as.numeric(as.character(exports_data$`Total oil exports (inc. ships' and aircraft stores) (ML)`))
  
  # Assign label for visualization
  exports_data$label <- exports_data$`Destination country`
  
  # Generate the treemap
  tm <- treemap(exports_data,
                index = "label",
                vSize = "Total oil exports (inc. ships' and aircraft stores) (A$m)",
                vColor = "Total oil exports (inc. ships' and aircraft stores) (ML)",
                title = "Oil Exports to various countries - 2023",
                palette = "Greens")
  
  tm_data <- as.data.frame(tm$tm)
  
  # Join with original dataset to enhance tooltip information
  tm_data <- tm_data %>% 
    left_join(exports_data, by = c("label" = "label"))
  
  # Prepare the interactive plotly visual
  fig <- plot_ly(
    type = "treemap",
    labels = tm_data$label,
    parents = NA,
    values = tm_data$vSize,
    textinfo = "label",
    hoverinfo = "text",
    text = paste("Country: ", tm_data$label, "<br>",
                 "Total oil exports (A$m): ", tm_data$`Total oil exports (inc. ships' and aircraft stores) (A$m)`, "<br>",
                 "Total oil exports (ML): ", tm_data$`Total oil exports (inc. ships' and aircraft stores) (ML)`)
  ) %>%
    layout(
      title = "Oil Exports to various countries - 2023",
      margin = list(t = 50, l = 25, r = 25, b = 25)
    )
  
  return(fig)
}

# Call the function to generate the plot
exports_by_country()
