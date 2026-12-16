library(dplyr)
library(knitr)

drinksStats <- gdp_vs_drinks_by_alc_type %>%
  pivot_wider(
    names_from = `Drink Type`,
    values_from = Servings
  ) %>%
  arrange(`GDP per Capita`)

countryCount <- nrow(drinksStats)
groupSize <- countryCount %/% 4
topUpperGroupRow <- countryCount - groupSize + 1

lowGDPcountries <- drinksStats[1:groupSize, ]
highGDPcountries <- drinksStats[topUpperGroupRow:countryCount, ]

drinksStats <- data.frame(
  Drink = c("Beer", "Spirits", "Wine"),
  Low_GDP_Median = c(
    median(lowGDPcountries$Beer, na.rm = TRUE),
    median(lowGDPcountries$Spirit, na.rm = TRUE),
    median(lowGDPcountries$Wine, na.rm = TRUE)
  ),
  High_GDP_Median = c(
    median(highGDPcountries$Beer, na.rm = TRUE),
    median(highGDPcountries$Spirit, na.rm = TRUE),
    median(highGDPcountries$Wine, na.rm = TRUE)
  )
) %>%
  mutate(Difference = High_GDP_Median - Low_GDP_Median)


knitr::kable(
  drinksStats,
  col.names = c("Drink", "Lowest 40", "Highest 40", "Difference"),
  digits = 1
)
  
  



drinksVisualData <- drinksStats %>%
  rename(
    `Bottom quarter` = Low_GDP_Median,
    `Top quarter` = High_GDP_Median
  ) %>%
  pivot_longer(
    cols = `Bottom quarter`:`Top quarter`,
    names_to = "GDP_Group",
    values_to = "Median_Servings"
  )

ggplot(
  data = drinksVisualData,
  mapping = aes(x = Median_Servings, y = Drink)
) +
  geom_line(
    aes(group = Drink),
    color = "#BC204B"
  ) +
  geom_point(
    aes(color = GDP_Group),
    size = 3.5
  ) +
  scale_color_manual(
    values = c("#1E407C", "#006D77")
  ) +
  labs(
    title = "Median Drink Servings by GDP per Capita",
    x = "Median servings",
    y = "Drink type",
    color = "GDP per Capita group"
  ) +
  theme_bw()


  