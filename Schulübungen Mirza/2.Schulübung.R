# 2. Schulübung - ggplot
# year und body_mass_g

library(tidyverse)
library(palmerpenguins)

ggplot(penguins,
       aes(x = year, y = body_mass_g)) +
  geom_point() +
  geom_smooth() +
  labs(x = "Jahr", y = "Körpermasse (g)")
