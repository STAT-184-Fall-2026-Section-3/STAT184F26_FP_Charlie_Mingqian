install.packages(c("WDI", "readxl", "dplyr", "readr", "janitor"))
library(WDI)
library(readxl)
library(dplyr)
library(readr)
library(janitor)

dir.create("data", showWarnings = FALSE)

# wdi data
wb_raw <- WDI(
  country   = "all",
  indicator = c(gdp_pc   = "NY.GDP.PCAP.CD",   # GDP per capita, current US$
                life_exp = "SP.DYN.LE00.IN"),  # life expectancy at birth
  start = 2010, end = 2010,
  extra = TRUE
)
