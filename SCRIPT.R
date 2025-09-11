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

##### step by step exercise

gapminder_19 <- gapminder %>% 
  filter(time == 2019) %>% 
  drop_na(gini, hapiscore_whr) ## data selction and dropping NAs

ggplot() ### shows only the empty plot "space"
## we need to first specify which data 
ggplot(data=gapminder_19)
## and then the mapping
ggplot(
  data = gapminder_19,
  aes(x = gini, y = hapiscore_whr) ## this adds the axis! data is not yet mapped
)

## to see data we need to add a visualization (geom) layer
ggplot(
  data = gapminder_19,
  aes(x = working_hours_week, y = hapiscore_whr),
) +
  geom_point() +
  labs(x = "Weekly work hours", y = "happiness score")



