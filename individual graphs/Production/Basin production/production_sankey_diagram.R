# Load necessary libraries
library(networkD3)
library(readxl)

print(getwd())
print(list.files())

create_sankey_diagram <- function(input) {
  data_sankey <- read_excel("individual graphs/Production/Basin production/Basin Production.xlsx", sheet = "Sheet1")
  year_selected <- input$year
  row_selected <- which(data_sankey$`Financial Year` == year_selected)
  
  nodes <- data.frame(name = c(paste0("Amadeus / Bonaparte / Canning (ML): \n", data_sankey[row_selected, 2]), 
                               paste0("Browse / Carnarvon / Perth (ML): \n", data_sankey[row_selected, 3]), 
                               paste0("Gippsland / Otway / Bass (ML): \n", data_sankey[row_selected, 4]), 
                               paste0("Cooper-Eromanga / Surat-Bowen (ML): \n", data_sankey[row_selected, 5]), 
                               paste0("Total production(ML): \n", data_sankey[row_selected, 6])))
  
  links <- data.frame(source = c(0, 1, 2, 3),
                      target = c(4, 4, 4, 4),
                      value = as.numeric(data_sankey[row_selected, 2:5]),
                      stringsAsFactors = FALSE)
  
  links$LinkGroup <- paste0("From ", nodes$name[links$source + 1], " to ")
  
  sankeyNetwork(Links = links, Nodes = nodes, Source = "source", Target = "target", 
                Value = "value", NodeID = "name", units = "ML", fontSize = 15, nodeWidth = 30, 
                LinkGroup = "LinkGroup")
}

