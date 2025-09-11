### data visualization course sept. 2025
rm(list = ls())

library(tidyverse)
library(here)

getwd() ## check that the project folder is the working directory
gapminder <- readRDS("gapminder_dat.rds") ## load the data after download

View(gapminder)
names(gapminder)
