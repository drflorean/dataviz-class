### data visualization course sept. 2025
rm(list = ls())

library(tidyverse)
library(here)

getwd() ## check that the project folder is the working directory
gapminder <- readRDS("data/gapminder_dat.rds") ## load the data after download

View(gapminder)
names(gapminder)
str(gapminder)

### scatterplot

gapminder_23 <- gapminder %>% filter(time == 2023)

scatter <- ggplot(data = gapminder_23, aes(x = gini, y = hapiscore_whr)) +
  geom_point()
scatter

ggplot(data = gapminder_23, aes(x = gini, y = hapiscore_whr)) +
  geom_point(aes(color = world_4region, size=gdp_pcap, alpha = 0.7)) +
  labs(x = "Gini-Koeffizient", y ="Happiness score (WHR)")

ggplot(data = gapminder_23, aes(x = gini, y = hapiscore_whr)) +
  geom_point(aes(color = world_4region, size=gdp_pcap, alpha = 0.7)) +
  geom_smooth(aes(color = world_4region)) +
  labs(x = "Gini-Koeffizient", y ="Happiness score (WHR)")

  
