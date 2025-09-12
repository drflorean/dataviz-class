#### day two - data visualization workshop

libraries <- c("tidyverse", "here", "GGally", 
          "RColorBrewer", "colorblindcheck", 
          "patchwork", "ggthemes", "gganimate", 
          "ggtext", "ggrepel", "ggridges", 
          "ggwordcloud", "paletteer", "plotly",
          "readxl", "showtext", "htmlwidgets", 
          "ggview", "scales", "gifski", "av")

installed_libs <- libraries %in% rownames(installed.packages())
if (any(installed_libs==FALSE)) {
  install.packages(libraries[!installed_libs])
}

lapply(libraries, library, character.only=T)


