install.packages(c("WDI", "readxl", "dplyr", "readr", "janitor", "countrycode"))
library(WDI)
library(readxl)
library(dplyr)
library(readr)
library(janitor)
library(countrycode)

dir.create("data", showWarnings = FALSE)

drinks_table <- read.csv("data/drinks.csv")

drinks_columns <- drinks_table %>%
  select(country, total_litres_of_pure_alcohol) %>%
  rename(Country = country, "Total Litres of Alcohol" = total_litres_of_pure_alcohol)


# wdi data
wb_raw <- WDI(
  country   = "all",
  indicator = c(gdp_pc   = "NY.GDP.PCAP.CD",   # GDP per capita, current US$
                life_exp = "SP.DYN.LE00.IN"),  # life expectancy at birth
  start = 2010, end = 2010,
  extra = TRUE
)

wb_columns <- wb_raw %>%
  select(country, gdp_pc) %>%
  rename(Country = country, "GDP per Capita" = gdp_pc)

View(wb_raw)
wb <- wb_raw %>%
  filter(region != "Aggregates") %>%             # drop "World", "Euro area", etc.
  select(iso3c, gdp_pc, life_exp, region, income)

# pew data
pew_raw <- read_csv("data/Religious_Composition_by_Country_2010-2050(rounded_population).csv")

pew <- pew_raw %>%
  filter(level==1, Year==2010) %>%
  mutate(across(Christians:`All Religions`,
                ~ parse_number(str_replace(.x, "<10,000", "0")))) %>%
  mutate(pct_christian    = Christians   / `All Religions` * 100,
         pct_muslim       = Muslims      / `All Religions` * 100,
         pct_unaffiliated = Unaffiliated / `All Religions` * 100) %>%
  mutate(iso3c = countrycode(Country, origin = "country.name", destination = "iso3c")) %>%
  filter(!is.na(iso3c)) %>%
  select(iso3c, Country, Region, pct_christian, pct_muslim, pct_unaffiliated)

