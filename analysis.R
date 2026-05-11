

library(tidyverse)

data <- read_csv("data.csv")

glimpse(data)

# Mini analysis: energy, sleep and breaks

library(tidyverse)

data <- read_csv("data.csv")

glimpse(data)

summary_table <- data |>
  summarise(
    average_sleep = mean(sleep_hours),
    average_breaks = mean(breaks),
    average_energy = mean(energy),
    average_mood = mean(mood)
  )

print(summary_table)

ggplot(data, aes(x = sleep_hours, y = energy)) +
  geom_point() +
  labs(
    title = "Sleep and energy",
    x = "Sleep hours",
    y = "Energy level"
  )

ggplot(data, aes(x = breaks, y = mood)) +
  geom_point() +
  labs(
    title = "Breaks and mood",
    x = "Number of breaks",
    y = "Mood"
  )

# Find dagen med den højeste energi og vis den i en tabel
top_energy_day <- data |>
  slice_max(energy, n = 1)

# Vis resultatet
print(top_energy_day)

# Find dagen med det bedste humør relativt til søvntimer
mood_sleep_ratio <- data |>
  mutate(mood_per_sleep = mood / sleep_hours) |>
  slice_max(mood_per_sleep, n = 1)

# Vis resultatet
print(mood_sleep_ratio)

# Visualisering af sammenhængen mellem søvn og humør
ggplot(data, aes(x = sleep_hours, y = mood)) +
  geom_point(size = 3, color = "steelblue") + # Tilføjer punkterne
  geom_smooth(method = "lm", color = "red", se = FALSE) + # Tilføjer en rød trendlinje
  labs(
    title = "Sammenhæng mellem søvn og humør",
    subtitle = "Trendlinjen viser den generelle tendens i data",
    x = "Søvntimer",
    y = "Humør (1-10)"
  ) +
  theme_minimal()

ggplot(data, aes(x = day, y = energy)) +
  geom_col() +
  labs(title = "Energy by day")