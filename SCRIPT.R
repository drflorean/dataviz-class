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
  aes(x = working_hours_week, y = hapiscore_whr) ### added x y variables
) +
  geom_point() +
  labs(x = "Weekly work hours", y = "happiness score")

### adding color for regions
ggplot(
  data = gapminder_19,
  aes(x = working_hours_week, y = hapiscore_whr, 
      color= world_4region), ### highlighting different world regions
) +
  geom_point() +
  labs(x = "Weekly work hours", y = "happiness score")

### 
ggplot(
  data = gapminder_19,
  aes(x = working_hours_week, y = hapiscore_whr) ### highlighting different world regions
) +
  geom_point( 
    size = 3, ## making them a lil larger
    alpha = .8, ## avoid overlapping blobs
    aes(color = world_4region) ### this aes is applied only to this layer
  ) +
  geom_smooth(color = "grey40") + ### geom_smooth takes the main aes argument unless otherwise specified
  labs(x = "Weekly work hours", y = "happiness score",
       color = "Region", title = "Work makes happy?")
  

### we can GLOBAL aes set in ggplot(), LOCAL aes for each geom_() layer and
### not aes but characteristics set in each layer as well
### the AES sets the mapping of some aesthetic characteristics with data

#### exercise 2
#### line plot - time-varying

gapminder_w <- gapminder %>% filter(west_and_rest == "west")

ggplot(
  data = gapminder_w,
  aes(x = time, y = working_hours_week)
) +
  geom_line(aes(color=country)) +
  xlim(1976, 2020)

names(gapminder_w)
unique(gapminder_w$unhcr_region)

co <- c("deu", "esp", "ita", "gbr", "usa")
gap_small <- gapminder_w %>% filter(country %in% co)

## line plot
### small selection of countries
ggplot(
  data = gapminder %>% filter(country %in% co), ### it's possible to filter directlz here
  aes(x = time, y = working_hours_week)
) +
  geom_line(aes(color=country)) + ## group works as well instead of color
  xlim(1976, 2020) +
  labs(x = "Year", y = "Average weekly work hours",
       title = "Working less all across the board")

### plotting Germany among different countries
ggplot() +
  geom_line(data = gapminder %>% filter(country == "deu"), 
            aes(x = time, y = gini), 
            color = "gold",
            size = 2) +
  geom_line(data = gapminder %>% filter(world_4region == "europe") %>% filter(country != "deu"),
            aes(x = time, y = gini, group = country),
            color = "grey80")+
  xlim(1950,2020)

