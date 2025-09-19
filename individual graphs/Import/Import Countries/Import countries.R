# import_countries.R
library(treemap)
library(plotly)
library(readxl)
library(dplyr)

imports_by_country <- function() {
  imports_data <- read_excel("individual graphs/Import/Import Countries/Imports_2023_Summary_excel.xlsx")
  
  imports_data$`Total oil imports (A$m)` <- as.numeric(as.character(imports_data$`Total oil imports (A$m)`))
  imports_data$`Total oil imports (ML)` <- as.numeric(as.character(imports_data$`Total oil imports (ML)`))
  
  imports_data$label <- imports_data$`Source country`
  
  tm <- treemap(imports_data,
                index = "label",
                vSize = "Total oil imports (A$m)",
                vColor = "Total oil imports (ML)",
                title = "Oil Imports from various countries - 2023",
                palette = "Blues")
  
  tm_data <- as.data.frame(tm$tm)
  
  tm_data <- tm_data %>% 
    left_join(imports_data, by = c("label" = "label"))
  
  fig <- plot_ly(
    type = "treemap",
    labels = tm_data$label,
    parents = NA,
    values = tm_data$vSize,
    textinfo = "label",
    hoverinfo = "text",
    text = paste("Country: ", tm_data$label, "<br>",
                 "Total oil imports (A$m): ", tm_data$`Total oil imports (A$m)`, "<br>",
                 "Total oil imports (ML): ", tm_data$`Total oil imports (ML)`)
  ) %>%
    layout(
      title = "Oil Imports from various countries - 2023",
      margin = list(t = 50, l = 25, r = 25, b = 25)
    )
  
  return(fig)
}
