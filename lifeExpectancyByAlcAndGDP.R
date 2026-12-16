library(tidyverse)
library(ggplot2)

country_data <- left_join(
  x = gdp_total_alcohol_consumption,
  y = wb_raw %>%
    select(country, life_exp),
  by = join_by(
    Country == country
  ) 
)

lowGDP <- quantile(country_data$`GDP per Capita`, probs = 1/3)
highGDP <- quantile(country_data$`GDP per Capita`, probs = 2/3)

country_by_gdp_level <- country_data %>%
  mutate(
    GDP_group = ifelse(
      `GDP per Capita` <= lowGDP, "Low GDP",
      ifelse(`GDP per Capita` <= highGDP, "Middle GDP", "High GDP")
    ),
    GDP_group = factor(
      GDP_group,
      levels = c("Low GDP", "Middle GDP","High GDP")
    )
  )

country_by_alc_level <- country_by_gdp_level %>%
  group_by(GDP_group) %>%
  mutate(
    cutoff = median(`Total Litres of Alcohol`),
    alc_group = ifelse(
      `Total Litres of Alcohol` <= cutoff, "Low Alcohol", "High Alcohol"
    ),
    alc_group = factor(
      alc_group,
      levels = c("Low Alcohol", "High Alcohol")
    )
  )

country_total_info <- country_by_alc_level %>%
  group_by(GDP_group, alc_group) %>%
  summarize(
    mean_life_expect = mean(life_exp),
    countries = n(),
    .groups = "drop"
  )

ggplot(
  data = country_total_info,
  mapping = aes(
    x = GDP_group,
    y = mean_life_expect,
    fill = alc_group
  )
) +
  geom_bar(
    stat = "identity",
    position = "dodge"
    ) +
  labs(
    title = "Mean Life Expectancy By GDP and Alcohol Consumption",
    x = "GDP per Capita group",
    y = "Mean Life Expectancy",
    fill = "Alcohol Consumption"
    ) +
  theme_minimal()


