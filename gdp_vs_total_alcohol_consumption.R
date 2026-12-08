library(ggplot2)
library(dplyr)

drinks_table <- read.csv("data/drinks.csv")

drinks_columns <- drinks_table %>%
  select(country, total_litres_of_pure_alcohol) %>%
  rename(Country = country, "Total Litres of Alcohol" = total_litres_of_pure_alcohol)

wb_columns <- wb_raw %>%
  select(country, gdp_pc) %>%
  rename(Country = country, "GDP per Capita" = gdp_pc)

gdp_total_alcohol_consumption <- left_join(
  x = drinks_columns,
  y = wb_columns,
  by = join_by(
    Country == Country
  )
) %>%
  filter(
    !is.na(`GDP per Capita`)
  )

ggplot(
  data = gdp_total_alcohol_consumption,
  mapping = aes(
    x = `GDP per Capita`,
    y = `Total Litres of Alcohol`
  )
) + 
  geom_point(
    size = 1.5, 
    alpha = 0.6,
    color = "#1E407C"
    ) +
  labs(
    title = "GDP per Capita by Total Alcohol Consumption",
    x = "GDP per Capita",
    y = "Total Litres of Alcohol"
  ) +
  theme_minimal() +
  theme(
    text = element_text(size = 14)
  )
  
