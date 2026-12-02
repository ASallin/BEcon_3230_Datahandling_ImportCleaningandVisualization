##################################################
## Lecture 10 Data Handling
## Aurélien Sallin
## December 2026
##################################################


# Our example ---------------------------------

library(tidyverse)
library(readxl)

costs <- read_excel("data/health_costs_canton.xlsx") # <- check your own path

# Keep only total and CH
costs <- costs |>
  filter(sex == "total" & canton == "CH")

# Add growth costs
costs <- costs |>
  arrange(canton, year) |>
  group_by(canton) |>
  mutate(
    lag = lag(cost_pc),
    growth = cost_pc / lag - 1
  ) |>
  ungroup()


# Have 0% sit at 4'000
costs <- costs |>
  mutate(sec_axis_growth = 4000 + (growth *10000))


# Basic graph as in L9
bp <- costs |>
  filter(year >= 2010) |>
  ggplot(aes(x = year, y = cost_pc)) +
  geom_col(fill = "dodgerblue3", width = 0.6) +
  coord_cartesian(ylim = c(3000, 5000), xlim = c(2010, 2024))

# Add the second axis with growth rate
bp <- bp +
  geom_line(aes(y = sec_axis_growth), linewidth = 1.25) +
  geom_point(aes(y = sec_axis_growth), size = 5) +
  geom_label(
    data = ~ filter(.x, year %in% c(2012, 2020, 2021, 2024)),
    aes(y = sec_axis_growth, label = scales::percent(growth, accuracy = 0.1)),
    nudge_y = 70,
    fill = "#0d1b2a",
    color = "white",
    family = "mono"
  ) +
  geom_hline(yintercept = 4000, linewidth = 1)

# Now update the theme
bp <- bp +
  scale_y_continuous(
    breaks = seq(from = 3000, to = 5000, by = 500),
    sec.axis = sec_axis(
      transform = ~ (. - 4000) / 10000,
      breaks = seq(-0.10, 0.10, by = 0.05),
      labels = scales::label_percent(accuracy = 1)
    ),
    labels = scales::number_format()
  ) +
  labs(
    x = NULL,
    y = NULL,
    caption = "x-Achse: Jahre\ny-Achse: Franken (Säulen) und Veränderung in % (Linie)"
  ) +
  scale_x_continuous(
      breaks = seq(2010, 2024, by = 2)
  ) +
  theme_classic()

bp


# Now using Claude to make a theme that is more or less like the original.
# We can save themes and graphs commands in a list and apply them to the
# graph

# 1. Style components, stored in a list so they can be added to any plot
mokke_style <- list(
  theme_minimal(base_size = 12),
  theme(
    panel.grid.major.x    = element_blank(),
    panel.grid.minor      = element_blank(),
    panel.grid.major.y    = element_line(color = "grey85", linewidth = 0.3),
    axis.text.x           = element_text(color = "#e05a5a"),
    axis.text.y.left      = element_text(color = "#4a8fd6"),
    axis.text.y.right     = element_text(color = "grey30"),
    legend.position       = "bottom",
    legend.justification  = "left",
    legend.box            = "vertical",
    legend.box.just       = "left",
    legend.spacing.y      = unit(0, "pt"),
    legend.text           = element_text(face = "bold"),
    plot.caption          = element_text(hjust = 0, face = "bold", size = 11),
    plot.caption.position = "plot"
  )
)

# 2. Added on top of my graph
bp + mokke_style


# For legends in color, we need to change the logic of the graph slightly: the legend is property of the aes for each geometry.
costs |>
  filter(year >= 2010) |>
  ggplot(aes(x = year)) +
  geom_col(
    aes(y = cost_pc, fill = "Kosten pro versicherte Person in CHF"),
    width = 0.6
  ) +
  geom_hline(yintercept = 4000, linewidth = 0.6) +
  geom_line(
    aes(y = sec_axis_growth, color = "Veränderung gegenüber Vorjahr in %"),
    linewidth = 1
  ) +
  geom_point(
    aes(y = sec_axis_growth, color = "Veränderung gegenüber Vorjahr in %"),
    size = 3.5
  ) +
  coord_cartesian(ylim = c(3000, 5000), xlim = c(2010, 2024)) +
  geom_label(
    data = ~ filter(.x, year %in% c(2012, 2020, 2021, 2024)),
    aes(y = sec_axis_growth, label = scales::percent(growth, accuracy = 0.1)),
    nudge_y = 160,
    fill = "#0d1b2a",
    color = "white",
    family = "mono",
    linewidth = 0
  ) +
  scale_fill_manual(values = "#4a8fd6", name = NULL) +
  scale_color_manual(values = "#0d1b2a", name = NULL) +
  scale_y_continuous(
    breaks = seq(from = 3000, to = 5000, length.out = 6),
    labels = scales::label_number(big.mark = " "),
    sec.axis = sec_axis(
      transform = ~ (. - 4000) / 10000,
      breaks = seq(-0.10, 0.10, length.out = 6),
      labels = scales::label_percent(accuracy = 1)
    )
  ) +
  guides(
    fill = guide_legend(order = 1),
    color = guide_legend(order = 2)
  ) +
  labs(
    x = NULL,
    y = NULL,
    caption = "x-Achse: Jahre\ny-Achse: Franken (Säulen) und Veränderung in % (Linie)"
  ) +
  mokke_style




# Self-study I: The grammar of graphics in action ---------------------------------

head(mtcars) # mtcars is a built-in dataset in R

## From two dimensions...
ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  theme_bw()

## To three dimensions...
ggplot(mtcars, aes(x = wt, y = mpg, color=factor(gear))) +
  geom_point() +
  theme_bw()

## To four dimensions...
ggplot(mtcars, aes(x = wt, y = mpg, color=factor(gear), size = cyl)) +
  geom_point() +
  theme_bw()

## To five dimensions
ggplot(mtcars, aes(x = wt, y = mpg, color=factor(gear), size = cyl)) +
  geom_point() +
  facet_wrap(~am) +
  theme_bw()

## To six dimensions
ggplot(mtcars, aes(x = wt, y = mpg, color=factor(gear), size = cyl)) +
  geom_point() +
  facet_grid(am ~ carb) +
  theme_bw()







# Self-study II: A design problem ---------------------------------

dataChallenge <- data.frame(
  Location = rep(c("Bahamas Beach", "French Riviera", "Hawaiian Club"), each = 3),
  Fiscal_Year = rep(c("FY93", "FY94", "FY95"), times = 3),
  Revenue = c(
    250000, 275000, 350000,  # Bahamas Beach (FY93, FY94, FY95)
    260000, 200000, 210000,  # French Riviera (FY93, FY94, FY95)
    450000, 500000, 400000   # Hawaiian Club (FY93, FY94, FY95)
  )
)

ggplot(dataChallenge, aes(x = Fiscal_Year, y = Revenue, fill = Location)) +
  geom_bar(stat = "identity", position = position_dodge()) +
  labs(
    title = "Resort Revenues by Location and Year",
    x = "",
    y = "Revenue (in USD)"
  ) +
  scale_y_continuous(labels = scales::dollar) +
  scale_x_discrete(labels = c("1993", "1994", "1995")) +
  theme_classic() +
  theme(legend.position = "bottom")


ggplot(dataChallenge, aes(x = Fiscal_Year, y = Revenue, color = Location,
                          group = Location)) +
  geom_line() +
  labs(
    title = "Resort Revenues by Location and Year",
    x = "",
    y = "Revenue (in USD)"
  ) +
  scale_y_continuous(labels = scales::dollar) +
  scale_x_discrete(labels = c("1993", "1994", "1995"),
                   expand = expansion(add = c(0.5, 0.5))) +
  theme_classic() +
  theme(legend.position = "bottom")


ggplot(dataChallenge, aes(x = Fiscal_Year, y = Revenue, color = Location,
                          group = Location)) +
  geom_line(size = 2) +
  geom_text(data = dataChallenge[dataChallenge$Fiscal_Year == "FY95", ],
            aes(label = Location), hjust = 0, nudge_x = 0.1, nudge_y = 0) +
  labs(
    title = "Resort Revenues by Location and Year",
    x = "",
    y = "Revenue (in USD)"
  ) +
  scale_y_continuous(labels = scales::dollar, limits = c(0, 500000)) +
  scale_x_discrete(labels = c("1993", "1994", "1995"),
                   expand = expansion(add = c(0.5, 1))) +
  theme_classic() +
  theme(legend.position = "none")  +
  scale_color_brewer(palette = "Set1")


ggplot(dataChallenge, aes(x = Fiscal_Year, y = Revenue, color = Location,
                          group = Location)) +
  geom_line(size = 2) +
  geom_text(data = dataChallenge[dataChallenge$Fiscal_Year == "FY95", ],
            aes(label = Location), hjust = 0, nudge_x = 0.1, nudge_y = 0) +
  labs(
    title = "Resort Revenues by Location and Year",
    x = "",
    y = "Revenue (in USD)"
  ) +
  scale_y_continuous(labels = scales::dollar, limits = c(0, 500000)) +
  scale_x_discrete(labels = c("1993", "1994", "1995"),
                   expand = expansion(add = c(0.5, 1))) +
  theme_classic() +
  theme(legend.position = "none")  +
  scale_color_brewer(palette = "Set1")


ggplot(dataChallenge, aes(x = Fiscal_Year, y = Revenue, color = Location,
                          group = Location)) +
  geom_line(size = 2) +
  geom_text(data = dataChallenge[dataChallenge$Fiscal_Year == "FY95", ],
            aes(label = Location), hjust = 0, nudge_x = 0.1, nudge_y = 0) +
  labs(
    title = "Resort Revenues by Location and Year",
    x = "",
    y = "Revenue (in USD)"
  ) +
  scale_y_continuous(labels = scales::dollar, limits = c(0, 500000)) +
  scale_x_discrete(labels = c("1993", "1994", "1995"),
                   expand = expansion(add = c(0.5, 1))) +
  theme_classic() +
  theme(legend.position = "none") +
  scale_color_brewer(palette = "Greys")
