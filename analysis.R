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