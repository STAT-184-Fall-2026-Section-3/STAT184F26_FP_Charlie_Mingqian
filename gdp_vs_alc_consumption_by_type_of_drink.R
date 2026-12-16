library(ggplot2)
library(dplyr)
library(tidyverse)

drinks_table <- read.csv("data/drinks.csv")

drinks_by_alc_type <- drinks_table %>%
  rename(Country = country, Beer = beer_servings, Spirit = spirit_servings, Wine = wine_servings) %>%
  pivot_longer(
    cols = Beer:Wine,
    names_to = "Drink Type",
    values_to = "Servings"
  ) %>%
  select(Country, `Drink Type`, Servings)

gdp_vs_drinks_by_alc_type <- left_join(
  x = drinks_by_alc_type,
  y = wb_columns,
  by = join_by(
    Country == Country
  )
) %>%
  filter(
    !is.na(`GDP per Capita`)
  ) %>%
  select(Country, `GDP per Capita`, `Drink Type`, Servings)


ggplot(
  data = gdp_vs_drinks_by_alc_type,
  mapping = aes(
    x = `GDP per Capita`,
    y = Servings,
  )
) +
  geom_point(
    size = 1.5,
    alpha = 0.6,
    color = "#BC204B"
  ) +
  facet_grid(~`Drink Type`) +
  labs(
    title = "Drink Servings by GDP per Capita",
    x = "GDP per capita",
    y = "Servings"
  ) +
  theme_bw() +
  theme(
    text = element_text(size = 14)
  )
