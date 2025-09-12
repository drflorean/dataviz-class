#### animated graphs  ------------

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

### dataset load ----
getwd() ## check that the project folder is the working directory
gapminder <- readRDS("data/gapminder_dat.rds") ## load the data after download

gapminder_eu <- gapminder %>% 
  filter(world_4region == "europe") %>% 
  filter(time > 1900) %>%
  filter(time<2024)

gapminder_hap <- gapminder %>%
  filter(time==2020)

### initial scatterplot to animate ----

ggplot(data=gapminder_hap, 
       aes(x=gini, y=hapiscore_whr)
) +
  geom_point(
    alpha = .75,
    aes(color= world_4region, size= pop),
  ) +
  geom_smooth(
    color="grey70"
  ) +
  labs(
    x= "Gini coefficient", y= "Happiness score",
    title= "Happy, all other things equal",
    color = "World region", size = "Population"
  ) +
  theme_bw() + 
  scale_color_brewer(palette = "PuOr") +
  geom_text_repel(
    data=gapminder_hap %>% filter(world_4region == "asia"), 
    aes(label=country)
  )
