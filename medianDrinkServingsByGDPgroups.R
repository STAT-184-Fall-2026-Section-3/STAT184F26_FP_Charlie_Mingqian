library(dplyr)

drinksStats <- gdp_vs_drinks_by_alc_type %>%
  pivot_wider(
    names_from = `Drink Type`,
    values_from = Servings
  ) %>%
  arrange(`GDP per Capita`)

countryCount <- nrow(drinks_gdp_table)
groupSize <- countryCount %/% 4
topUpperGroupRow <- countryCount - groupSize + 1

lowGDPcountries <- drinks_gdp_table[1:groupSize, ]
highGDPcountries <- drinks_gdp_table[topUpperGroupRow:countryCount, ]

drinkStats <- data.frame(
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

View(drinkStats)

  